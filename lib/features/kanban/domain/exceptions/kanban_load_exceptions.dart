class KanbanServerException implements Exception {
  KanbanServerException([this.message]);

  final String? message;

  @override
  String toString() => 'KanbanServerException($message)';
}

class AuthException implements Exception {
  const AuthException();

  @override
  String toString() => 'AuthException';
}

/// Локального снимка канбана нет — сохранить правку нельзя.
class KanbanCacheEmptyException implements Exception {
  const KanbanCacheEmptyException();

  @override
  String toString() => 'KanbanCacheEmptyException';
}

/// В кэше нет строки с указанным [indicatorToMoId].
class KanbanTaskNotFoundException implements Exception {
  KanbanTaskNotFoundException(this.indicatorToMoId);

  final int indicatorToMoId;

  @override
  String toString() => 'KanbanTaskNotFoundException($indicatorToMoId)';
}
