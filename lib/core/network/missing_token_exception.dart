/// Нет Bearer-токена в сборке — показываем пользователю как отсутствие прав.
/// Выставляется из [AuthInterceptor], если запрос ушёл в Dio без настроенного токена.
class MissingTokenException implements Exception {
  const MissingTokenException();

  static const String userMessage = 'У вас нет прав на доступ к данным.';

  @override
  String toString() => userMessage;
}
