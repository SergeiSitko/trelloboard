import 'package:dio/dio.dart';

import 'package:kanbanboard/features/kanban/data/constants/indicators_api_paths.dart';
import 'package:kanbanboard/features/kanban/data/models/dto/mo_indicators_response_dto.dart';
import 'package:kanbanboard/features/kanban/data/models/kanban_indicators_query.dart';
import 'package:kanbanboard/features/kanban/domain/exceptions/network_exception.dart';

/// Только сеть: multipart → JSON → DTO. Без domain и без маппинга в сущности.
class IndicatorsRemoteDataSource {
  IndicatorsRemoteDataSource(this._dio);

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
      throw IndicatorsRemoteException(status, body);
    }
    if (body is! Map) {
      throw FormatException('get_mo_indicators: ожидался JSON-объект', body);
    }
    return MoIndicatorsResponseDto.fromJson(Map<String, dynamic>.from(body));
  }
}

class IndicatorsRemoteException implements Exception {
  IndicatorsRemoteException(this.statusCode, this.body);
  final int statusCode;
  final Object? body;
}

extension IndicatorsRemoteExceptionAsNetwork on IndicatorsRemoteException {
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
