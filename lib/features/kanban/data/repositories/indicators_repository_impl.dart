import 'package:dio/dio.dart';

import 'package:kanbanboard/core/network/missing_token_exception.dart';
import 'package:kanbanboard/features/kanban/data/datasources/indicators_local_datasource.dart';
import 'package:kanbanboard/features/kanban/data/datasources/indicators_remote_datasource.dart';
import 'package:kanbanboard/features/kanban/data/mappers/mo_indicators_mapper.dart';
import 'package:kanbanboard/features/kanban/data/models/dto/kpi_messages_dto.dart';
import 'package:kanbanboard/features/kanban/domain/entities/kpi_api_messages.dart';
import 'package:kanbanboard/features/kanban/data/models/kanban_indicators_query.dart';
import 'package:kanbanboard/features/kanban/domain/entities/kanban_page.dart';
import 'package:kanbanboard/features/kanban/domain/repositories/indicators_repository.dart';

class IndicatorsRepositoryImpl implements IndicatorsRepository {
  IndicatorsRepositoryImpl(
    this._remote,
    this._local,
    this._mapper,
  );

  final IndicatorsRemoteDataSource _remote;
  final IndicatorsLocalDataSource _local;
  final MoIndicatorsMapper _mapper;

  static final KanbanIndicatorsQuery _query = KanbanIndicatorsQuery.assignmentDefault;

  @override
  Future<KanbanPage> loadIndicators() async {
    final key = _query.cacheKey;

    final cached = await _local.readDto(key);
    if (cached != null) {
      final domain = _mapper.toDomain(cached);
      if (!domain.apiMessages.hasError) {
        return domain;
      }
    }

    try {
      final dto = await _remote.fetchMoIndicators(_query);
      if (dto.messages.hasServerError) {
        throw IndicatorsApiMessageException(dto.messages.error ?? '');
      }
      final domain = _mapper.toDomain(dto);
      await _local.saveDto(key, dto);
      return domain;
    } on DioException catch (e) {
      return _fallbackOrThrow(key, e);
    } on IndicatorsRemoteException catch (e) {
      return _fallbackOrThrow(key, e);
    }
  }

  Future<KanbanPage> _fallbackOrThrow(
    String key,
    Object cause,
  ) async {
    if (cause is DioException) {
      final err = cause.error;
      if (err is MissingTokenException) {
        throw err;
      }
    }
    final stale = await _local.readDto(key);
    if (stale != null) {
      return _mapper.toDomain(stale);
    }
    if (cause is DioException) {
      throw IndicatorsNetworkException(cause);
    }
    throw cause;
  }
}

class IndicatorsApiMessageException implements Exception {
  const IndicatorsApiMessageException(this.serverError);
  final String serverError;
}

class IndicatorsNetworkException implements Exception {
  IndicatorsNetworkException(this.cause);
  final DioException cause;
}
