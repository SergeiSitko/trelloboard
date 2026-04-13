import 'package:kanbanboard/features/kanban/domain/entities/task.dart';
import 'package:kanbanboard/features/kanban/domain/repositories/task_repository.dart';

class UpdateKanbanTaskNameUseCase {
  UpdateKanbanTaskNameUseCase(this._repository);

  final TaskRepository _repository;

  Future<TaskEntity> call(int indicatorToMoId, String newName) =>
      _repository.updateTaskName(indicatorToMoId, newName);
}
