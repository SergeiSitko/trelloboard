// ignore_for_file: library_private_types_in_public_api

import 'package:kanbanboard/core/base/base_store.dart';
import 'package:kanbanboard/core/base/ui_message_models.dart';
import 'package:kanbanboard/features/kanban/domain/entities/kanban_column.dart';
import 'package:kanbanboard/features/kanban/domain/entities/task.dart';
import 'package:kanbanboard/features/kanban/domain/repositories/task_repository.dart';
import 'package:kanbanboard/features/kanban/domain/use_cases/load_kanban_use_case.dart';
import 'package:kanbanboard/features/kanban/presentation/load_failure_message.dart';
import 'package:mobx/mobx.dart';

part 'kanban_feed_store.g.dart';

class KanbanFeedStore = _KanbanFeedStore with _$KanbanFeedStore;

abstract class _KanbanFeedStore extends BaseStore with Store {
  _KanbanFeedStore(this._loadKanban, this._repository);

  final LoadKanbanUseCase _loadKanban;
  final TaskRepository _repository;

  @observable
  Map<KanbanColumn, List<Task>>? columnTasks;

  @action
  Future<void> load() async {
    setLoading(true);
    try {
      final result = await _loadKanban();
      columnTasks = _buildColumnTasksMap(result.rows);
    } catch (e) {
      final ex = e is Exception ? e : Exception(e.toString());
      showSnackBar(
        message: kanbanLoadFailureMessage(ex),
        type: SnackBarType.error,
      );
    } finally {
      setLoading(false);
    }
  }

  Map<KanbanColumn, List<Task>> _buildColumnTasksMap(List<Task> rows) {
    if (rows.isEmpty) {
      return {};
    }
    final parentIds = rows.map((e) => e.parentId).toSet().toList()..sort();
    final result = <KanbanColumn, List<Task>>{};
    for (final p in parentIds) {
      final name = _columnTitleForParentId(p, rows);
      final tasks = rows
          .where((t) => t.parentId == p && t.indicatorToMoId != p)
          .toList()
        ..sort((a, b) => a.order.compareTo(b.order));
      result[KanbanColumn(parentId: p, name: name)] = tasks;
    }
    return result;
  }

  String _columnTitleForParentId(int parentId, List<Task> rows) {
    for (final r in rows) {
      if (r.indicatorToMoId == parentId) {
        return r.name;
      }
    }
    return 'Колонка $parentId';
  }

  @action
  Future<void> updateTaskName(int indicatorToMoId, String newName) async {
    final map = columnTasks;
    if (map == null) return;
    final name = newName.trim();
    if (name.isEmpty) return;
    try {
      final updated = await _repository.updateTaskName(indicatorToMoId, name);
      final newMap = <KanbanColumn, List<Task>>{};
      for (final e in map.entries) {
        newMap[e.key] = e.value
            .map(
              (t) => t.indicatorToMoId == indicatorToMoId ? updated : t,
            )
            .toList();
      }
      columnTasks = newMap;
    } catch (e) {
      final ex = e is Exception ? e : Exception(e.toString());
      showSnackBar(
        message: kanbanLoadFailureMessage(ex),
        type: SnackBarType.error,
      );
    }
  }

  @action
  Future<void> reorderCard({
    required int indicatorToMoId,
    required int parentId,
    required int order,
  }) async {
    throw UnimplementedError(
      'reorderCard($indicatorToMoId → parent $parentId, order $order)',
    );
  }

  @action
  Future<void> createTask({
    required String name,
    required int parentId,
  }) async {
    throw UnimplementedError('createTask("$name", parent $parentId)');
  }
}
