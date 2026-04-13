import 'package:kanbanboard/features/kanban/domain/entities/kanban_page.dart';
import 'package:kanbanboard/features/kanban/domain/entities/task.dart';

abstract class TaskRepository {
  Future<KanbanPage> loadKanbanPage();

  /// Обновляет название в локальном кэше и возвращает актуальную карточку.
  Future<Task> updateTaskName(int indicatorToMoId, String newName);

  /// Полная замена строк в локальном кэше (после DnD карточек).
  Future<void> persistKanbanRows(List<Task> rows);
}
