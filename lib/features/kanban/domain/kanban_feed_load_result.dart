import 'package:kanbanboard/features/kanban/domain/entities/task.dart';

/// Результат [LoadKanbanIndicatorsUseCase]: строки с API + warning/info для UI.
class KanbanFeedLoadResult {
  const KanbanFeedLoadResult({
    required this.rows,
    this.warningMessage,
    this.infoMessage,
  });

  final List<Task> rows;

  /// Не фатально: показать баннер / SnackBar.
  final String? warningMessage;

  /// Информация для пользователя (баннер или подсказка).
  final String? infoMessage;
}
