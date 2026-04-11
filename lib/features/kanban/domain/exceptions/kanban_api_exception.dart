/// Ошибка из `MESSAGES.error` после успешного HTTP; сценарий «что делать» — прервать загрузку и показать текст.
class KanbanApiException implements Exception {
  KanbanApiException(this.message);

  final String message;

  @override
  String toString() => message;
}
