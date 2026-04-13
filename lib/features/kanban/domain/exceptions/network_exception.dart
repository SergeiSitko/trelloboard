import 'package:freezed_annotation/freezed_annotation.dart';

part 'network_exception.freezed.dart';

enum NetworkFailureKind {
  httpError,
  timeout,
  connectionError,
  unknown,
}

@freezed
class NetworkException with _$NetworkException implements Exception {
  const factory NetworkException({
    required NetworkFailureKind kind,
    int? statusCode,
  }) = _NetworkException;

  const NetworkException._();

  @override
  String toString() => 'NetworkException($kind, statusCode: $statusCode)';
}
