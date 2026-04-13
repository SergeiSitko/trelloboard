import 'package:dio/dio.dart';

import 'package:kanbanboard/core/network/missing_token_exception.dart';
import 'package:kanbanboard/features/kanban/data/constants/indicator_instance_field_names.dart';
import 'package:kanbanboard/features/kanban/data/datasources/task_local_repository.dart';
import 'package:kanbanboard/features/kanban/data/datasources/task_remote_repository.dart';
import 'package:kanbanboard/features/kanban/data/mappers/task_mapper.dart';
import 'package:kanbanboard/features/kanban/data/models/dto/indicator_row_dto.dart';
import 'package:kanbanboard/features/kanban/data/models/dto/kpi_messages_dto.dart';
import 'package:kanbanboard/features/kanban/data/network/dio_network_exception.dart';
import 'package:kanbanboard/features/kanban/data/models/kanban_indicators_query.dart';
import 'package:kanbanboard/features/kanban/domain/entities/kanban_page.dart';
import 'package:kanbanboard/features/kanban/domain/entities/task.dart';
import 'package:kanbanboard/features/kanban/domain/exceptions/kanban_load_exceptions.dart';
import 'package:kanbanboard/features/kanban/domain/repositories/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  TaskRepositoryImpl(
    this._taskRemoteRepository,
    this._taskLocalRepository,
    this._mapper,
  );

  final TaskRemoteRepository _taskRemoteRepository;
  final TaskLocalRepository _taskLocalRepository;
  final TaskMapper _mapper;

  static final KanbanIndicatorsQuery _query = KanbanIndicatorsQuery.assignmentDefault;

  static const int _changeTaskOrderConcurrency = 8;

  @override
  Future<KanbanPageEntity> loadKanbanPage() async {
    final key = _query.cacheKey;

    final cached = await _taskLocalRepository.readDto(key);
    if (cached != null) {
      return _mapper.toDomain(cached);
    }

    try {
      final dto = await _taskRemoteRepository.fetchMoIndicators(_query);
      if (dto.messages.hasServerError) {
        final text = (dto.messages.error ?? '').trim();
        throw KanbanServerException(text.isEmpty ? null : text);
      }
      final domain = _mapper.toDomain(dto);
      await _taskLocalRepository.saveDto(key, dto);
      return domain;
    } on DioException catch (e) {
      if (e.error is MissingTokenException) {
        throw const AuthException();
      }
      throw e.asNetworkException;
    } on TaskRemoteException catch (e) {
      throw e.asNetworkException;
    }
  }

  @override
  Future<TaskEntity> updateTaskName(int indicatorToMoId, String newName) async {
    final name = newName.trim();
    if (name.isEmpty) {
      throw ArgumentError.value(newName, 'newName', 'must not be empty');
    }

    final key = _query.cacheKey;
    final cached = await _taskLocalRepository.readDto(key);
    final data = cached?.data;
    if (cached == null || data == null) {
      throw const KanbanCacheEmptyException();
    }

    final rows = data.rows;
    final idx = rows.indexWhere((r) => r.indicatorToMoId == indicatorToMoId);
    if (idx < 0) {
      throw KanbanTaskNotFoundException(indicatorToMoId: indicatorToMoId);
    }

    final row = rows[idx];

    try {
    final saveResult = await _taskRemoteRepository.saveIndicatorInstanceField(
      query: _query,
      indicatorToMoId: indicatorToMoId,
      fields: [(IndicatorInstanceFieldNames.name, name)],
    );
    if (saveResult.messages.hasServerError) {
        final text = (saveResult.messages.error ?? '').trim();
        throw KanbanServerException(text.isEmpty ? null : text);
      }
    } on DioException catch (e) {
      if (e.error is MissingTokenException) {
        throw const AuthException();
      }
      throw e.asNetworkException;
    } on TaskRemoteException catch (e) {
      throw e.asNetworkException;
    }

    final updatedRows = List<IndicatorRowDto>.from(rows);
    updatedRows[idx] = row.copyWith(name: name);
    final updatedData = data.copyWith(rows: updatedRows);
    final updatedCached = cached.copyWith(data: updatedData);
    await _taskLocalRepository.saveDto(key, updatedCached);

    return _mapper.rowToTask(updatedRows[idx]);
  }

  @override
  Future<void> changeTaskOrder(List<TaskEntity> rows) async {
    if (rows.isEmpty) {
      return;
    }
    try {
      for (var i = 0; i < rows.length; i += _changeTaskOrderConcurrency) {
        final end = i + _changeTaskOrderConcurrency;
        final slice = rows.sublist(i, end > rows.length ? rows.length : end);
        await Future.wait(slice.map(_changeTaskOrderForRow));
      }
    } on DioException catch (e) {
      if (e.error is MissingTokenException) {
        throw const AuthException();
      }
      throw e.asNetworkException;
    } on TaskRemoteException catch (e) {
      throw e.asNetworkException;
    }
  }

  Future<void> _changeTaskOrderForRow(TaskEntity task) async {
    final fields =
        task.indicatorToMoId == task.parentId
            ? <(String, String)>[
                (IndicatorInstanceFieldNames.order, '${task.order}'),
              ]
            : <(String, String)>[
                (IndicatorInstanceFieldNames.parentId, '${task.parentId}'),
                (IndicatorInstanceFieldNames.order, '${task.order}'),
              ];
    final saveResult = await _taskRemoteRepository.saveIndicatorInstanceField(
      query: _query,
      indicatorToMoId: task.indicatorToMoId,
      fields: fields,
    );
    if (saveResult.messages.hasServerError) {
      final text = (saveResult.messages.error ?? '').trim();
      throw KanbanServerException(text.isEmpty ? null : text);
    }
  }
}
