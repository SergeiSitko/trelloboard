import 'package:freezed_annotation/freezed_annotation.dart';

part 'kanban_load_exceptions.freezed.dart';

@freezed
class KanbanServerException with _$KanbanServerException implements Exception {
  const factory KanbanServerException([String? message]) = _KanbanServerException;

  const KanbanServerException._();

  @override
  String toString() => 'KanbanServerException($message)';
}

@freezed
class AuthException with _$AuthException implements Exception {
  const factory AuthException() = _AuthException;

  const AuthException._();

  @override
  String toString() => 'AuthException';
}

@freezed
class KanbanCacheEmptyException with _$KanbanCacheEmptyException implements Exception {
  const factory KanbanCacheEmptyException() = _KanbanCacheEmptyException;

  const KanbanCacheEmptyException._();

  @override
  String toString() => 'KanbanCacheEmptyException';
}

@freezed
class KanbanTaskNotFoundException with _$KanbanTaskNotFoundException implements Exception {
  const factory KanbanTaskNotFoundException({required int indicatorToMoId}) = _KanbanTaskNotFoundException;

  const KanbanTaskNotFoundException._();

  @override
  String toString() => 'KanbanTaskNotFoundException($indicatorToMoId)';
}
