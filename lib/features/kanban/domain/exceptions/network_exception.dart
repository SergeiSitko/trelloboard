/// Сбой сети на уровне домена — без текстов для UI (их задаёт presentation).
enum NetworkFailureKind {
  httpError,
  timeout,
  connectionError,
  unknown,
}

class NetworkException implements Exception {
  const NetworkException({
    required this.kind,
    this.statusCode,
  });

  final NetworkFailureKind kind;
  final int? statusCode;

  @override
  String toString() => 'NetworkException($kind, statusCode: $statusCode)';
}
