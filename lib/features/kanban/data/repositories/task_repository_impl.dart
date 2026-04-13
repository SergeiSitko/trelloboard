import 'package:dio/dio.dart';

import 'package:kanbanboard/core/network/missing_token_exception.dart';
import 'package:kanbanboard/features/kanban/data/datasources/indicators_local_datasource.dart';
import 'package:kanbanboard/features/kanban/data/datasources/indicators_remote_datasource.dart';
import 'package:kanbanboard/features/kanban/data/mappers/mo_indicators_mapper.dart';
import 'package:kanbanboard/features/kanban/data/models/dto/kpi_messages_dto.dart';
import 'package:kanbanboard/features/kanban/data/network/dio_network_exception.dart';
import 'package:kanbanboard/features/kanban/data/models/kanban_indicators_query.dart';
import 'package:kanbanboard/features/kanban/data/models/dto/indicator_row_dto.dart';
import 'package:kanbanboard/features/kanban/domain/entities/kanban_page.dart';
import 'package:kanbanboard/features/kanban/domain/entities/task.dart';
import 'package:kanbanboard/features/kanban/domain/exceptions/kanban_load_exceptions.dart';
import 'package:kanbanboard/features/kanban/domain/repositories/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  TaskRepositoryImpl(
    this._remote,
    this._local,
    this._mapper,
  );

  final IndicatorsRemoteDataSource _remote;
  final IndicatorsLocalDataSource _local;
  final MoIndicatorsMapper _mapper;

  static final KanbanIndicatorsQuery _query = KanbanIndicatorsQuery.assignmentDefault;

  @override
  Future<KanbanPage> loadKanbanPage() async {
    final key = _query.cacheKey;

    final cached = await _local.readDto(key);
    if (cached != null) {
      // Уже синхронизировали с сервером — показ и правки только из локального снимка.
      return _mapper.toDomain(cached);
    }

    try {
      final dto = await _remote.fetchMoIndicators(_query);
      if (dto.messages.hasServerError) {
        final text = (dto.messages.error ?? '').trim();
        throw KanbanServerException(text.isEmpty ? null : text);
      }
      final domain = _mapper.toDomain(dto);
      await _local.saveDto(key, dto);
      return domain;
    } on DioException catch (e) {
      if (e.error is MissingTokenException) {
        throw const AuthException();
      }
      throw e.asNetworkException;
    } on IndicatorsRemoteException catch (e) {
      throw e.asNetworkException;
    }
  }

  @override
  Future<Task> updateTaskName(int indicatorToMoId, String newName) async {
    final name = newName.trim();
    if (name.isEmpty) {
      throw ArgumentError.value(newName, 'newName', 'must not be empty');
    }

    final key = _query.cacheKey;
    final cached = await _local.readDto(key);
    final data = cached?.data;
    if (cached == null || data == null) {
      throw const KanbanCacheEmptyException();
    }

    final rows = data.rows;
    final idx = rows.indexWhere((r) => r.indicatorToMoId == indicatorToMoId);
    if (idx < 0) {
      throw KanbanTaskNotFoundException(indicatorToMoId);
    }

    final updatedRow = rows[idx].copyWith(name: name);
    final newRows = List<IndicatorRowDto>.from(rows)..[idx] = updatedRow;
    final newData = data.copyWith(rows: newRows);
    final newDto = cached.copyWith(data: newData);
    await _local.saveDto(key, newDto);
    return _mapper.rowToTask(updatedRow);
  }

  @override
  Future<void> persistKanbanRows(List<Task> rows) async {
    final key = _query.cacheKey;
    final cached = await _local.readDto(key);
    final data = cached?.data;
    if (cached == null || data == null) {
      throw const KanbanCacheEmptyException();
    }
    final dtos = rows.map(_mapper.taskToDto).toList();
    final newData = data.copyWith(rows: dtos);
    await _local.saveDto(key, cached.copyWith(data: newData));
  }
}
