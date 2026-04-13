import 'package:kanbanboard/features/kanban/domain/entities/task.dart';

/// Результат [LoadKanbanUseCase]: строки задач для канбана.
class KanbanFeedLoadResult {
  const KanbanFeedLoadResult({
    required this.rows,
  });

  final List<Task> rows;
}
