import 'package:kanbanboard/features/kanban/domain/exceptions/kanban_load_exceptions.dart';
import 'package:kanbanboard/features/kanban/domain/exceptions/network_exception.dart';

String kanbanLoadFailureMessage(Exception error) {
  if (error is NetworkException) {
    switch (error.kind) {
      case NetworkFailureKind.httpError:
        final code = error.statusCode;
        return code != null
            ? 'Сервер ответил с кодом $code.'
            : 'Ошибка ответа сервера.';
      case NetworkFailureKind.timeout:
        return 'Превышено время ожидания ответа.';
      case NetworkFailureKind.connectionError:
        return 'Нет соединения с сервером.';
      case NetworkFailureKind.unknown:
        return 'Не удалось загрузить данные.';
    }
  }
  if (error is KanbanServerException) {
    final m = error.message;
    if (m != null && m.isNotEmpty) return m;
    return 'Ошибка сервера';
  }
  if (error is AuthException) {
    return 'У вас нет прав на доступ к данным.';
  }
  if (error is KanbanCacheEmptyException) {
    return 'Нет сохранённых данных канбана. Обновите страницу.';
  }
  if (error is KanbanTaskNotFoundException) {
    return 'Задача не найдена в кэше. Обновите страницу.';
  }
  return error.toString();
}
