import 'package:kanbanboard/core/extensions/nullable_string.dart';
import 'package:kanbanboard/features/kanban/domain/entities/kpi_api_messages.dart';
import 'package:kanbanboard/features/kanban/domain/exceptions/kanban_load_exceptions.dart';
import 'package:kanbanboard/features/kanban/domain/kanban_feed_load_result.dart';
import 'package:kanbanboard/features/kanban/domain/repositories/task_repository.dart';

class LoadKanbanUseCase {
  LoadKanbanUseCase(this._repository);

  final TaskRepository _repository;

  Future<KanbanFeedLoadResultEntity> call() async {
    final page = await _repository.loadKanbanPage();
    final msg = page.apiMessages;
    if (msg.hasError) {
      final text = msg.error?.trim();
      throw KanbanServerException(text.isNullOrEmpty ? null : text);
    }
    return KanbanFeedLoadResultEntity(rows: page.rows);
  }
}
