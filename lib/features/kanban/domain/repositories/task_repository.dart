import 'package:kanbanboard/features/kanban/domain/entities/kanban_page.dart';
import 'package:kanbanboard/features/kanban/domain/entities/task.dart';

abstract class TaskRepository {
  Future<KanbanPageEntity> loadKanbanPage();

  Future<TaskEntity> updateTaskName(int indicatorToMoId, String newName);

  Future<void> persistKanbanRows(List<TaskEntity> rows);
}
