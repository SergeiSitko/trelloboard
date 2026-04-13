import 'package:kanbanboard/features/kanban/domain/entities/task.dart';
import 'package:kanbanboard/features/kanban/domain/repositories/task_repository.dart';

class ChangeTaskOrderUseCase {
  ChangeTaskOrderUseCase(this._repository);

  final TaskRepository _repository;

  Future<void> call(List<TaskEntity> rows) => _repository.persistKanbanRows(rows);
}
