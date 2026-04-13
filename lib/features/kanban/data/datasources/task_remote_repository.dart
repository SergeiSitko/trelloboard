import 'package:dio/dio.dart';

import 'package:kanbanboard/features/kanban/data/constants/indicators_api_paths.dart';
import 'package:kanbanboard/features/kanban/data/constants/indicators_request_field_names.dart';
import 'package:kanbanboard/features/kanban/data/models/dto/mo_indicators_response_dto.dart';
import 'package:kanbanboard/features/kanban/data/models/dto/save_indicator_response_dto.dart';
import 'package:kanbanboard/features/kanban/data/models/kanban_indicators_query.dart';
import 'package:kanbanboard/features/kanban/domain/exceptions/network_exception.dart';

class TaskRemoteRepository {
  TaskRemoteRepository(this._dio);

  final Dio _dio;

  Future<MoIndicatorsResponseDto> fetchMoIndicators(KanbanIndicatorsQuery query) async {
    final formData = FormData.fromMap(query.toFormMap());
    final response = await _dio.post<dynamic>(
      IndicatorsApiPaths.getMoIndicators,
      data: formData,
    );

    final status = response.statusCode ?? 0;
    final body = response.data;
    if (status != 200 || body == null) {
      throw TaskRemoteException(status, body);
    }
    if (body is! Map) {
      throw FormatException('get_mo_indicators: ожидался JSON-объект', body);
    }
    return MoIndicatorsResponseDto.fromJson(Map<String, dynamic>.from(body));
  }

  Future<SaveIndicatorResponseDto> saveIndicatorInstanceField({
    required KanbanIndicatorsQuery query,
    required int indicatorToMoId,
    required List<(String fieldName, String fieldValue)> fields,
  }) async {
    final formData = FormData();
    formData.fields.addAll([
      MapEntry(IndicatorsRequestFieldNames.periodStart, query.periodStart),
      MapEntry(IndicatorsRequestFieldNames.periodEnd, query.periodEnd),
      MapEntry(IndicatorsRequestFieldNames.periodKey, query.periodKey),
      MapEntry(IndicatorsRequestFieldNames.indicatorToMoId, '$indicatorToMoId'),
    ]);
    for (final f in fields) {
      formData.fields.add(MapEntry(IndicatorsRequestFieldNames.fieldName, f.$1));
      formData.fields.add(MapEntry(IndicatorsRequestFieldNames.fieldValue, f.$2));
    }
    formData.fields.add(
      MapEntry(IndicatorsRequestFieldNames.authUserId, '${query.authUserId}'),
    );

    final response = await _dio.post<dynamic>(
      IndicatorsApiPaths.saveIndicatorInstanceField,
      data: formData,
    );

    final status = response.statusCode ?? 0;
    final body = response.data;
    if (status != 200 || body == null) {
      throw TaskRemoteException(status, body);
    }
    if (body is! Map) {
      throw FormatException('save_indicator_instance_field: ожидался JSON-объект', body);
    }
    return SaveIndicatorResponseDto.fromJson(Map<String, dynamic>.from(body));
  }
}

class TaskRemoteException implements Exception {
  TaskRemoteException(this.statusCode, this.body);
  final int statusCode;
  final Object? body;
}

extension TaskRemoteExceptionAsNetwork on TaskRemoteException {
  NetworkException get asNetworkException {
    if (statusCode != 0) {
      return NetworkException(
        kind: NetworkFailureKind.httpError,
        statusCode: statusCode,
      );
    }
    return const NetworkException(kind: NetworkFailureKind.unknown);
  }
}
