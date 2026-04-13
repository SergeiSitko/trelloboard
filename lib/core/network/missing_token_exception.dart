import 'package:freezed_annotation/freezed_annotation.dart';

part 'missing_token_exception.freezed.dart';

@freezed
class MissingTokenException with _$MissingTokenException implements Exception {
  const factory MissingTokenException() = _MissingTokenException;

  const MissingTokenException._();

  static const String userMessage = 'У вас нет прав на доступ к данным.';

  @override
  String toString() => userMessage;
}
