import 'package:dio/dio.dart';

import 'package:kanbanboard/features/kanban/domain/exceptions/network_exception.dart';

extension DioExceptionAsNetwork on DioException {
  NetworkException get asNetworkException {
    final response = this.response;
    if (response != null) {
      return NetworkException(
        kind: NetworkFailureKind.httpError,
        statusCode: response.statusCode,
      );
    }
    switch (type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkException(kind: NetworkFailureKind.timeout);
      case DioExceptionType.connectionError:
        return const NetworkException(kind: NetworkFailureKind.connectionError);
      default:
        return const NetworkException(kind: NetworkFailureKind.unknown);
    }
  }
}
