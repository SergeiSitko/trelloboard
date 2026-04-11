// ignore_for_file: library_private_types_in_public_api

import 'package:kanbanboard/core/base/base_store.dart';
import 'package:kanbanboard/features/kanban/domain/entities/kanban_column.dart';
import 'package:kanbanboard/features/kanban/domain/entities/task.dart';
import 'package:kanbanboard/features/kanban/domain/use_cases/load_kanban_indicators_use_case.dart';
import 'package:mobx/mobx.dart';

part 'kanban_feed_store.g.dart';

/// Стор ленты/канбана: UI → use case → repository → data → domain сюда.
class KanbanFeedStore = _KanbanFeedStore with _$KanbanFeedStore;

abstract class _KanbanFeedStore extends BaseStore with Store {
  _KanbanFeedStore(this._loadKanbanIndicators);

  final LoadKanbanIndicatorsUseCase _loadKanbanIndicators;

  /// `null` — ещё не загружали; иначе карта колонок из [rows] use case.
  @observable
  Map<KanbanColumn, List<Task>>? columnTasks;

  /// Из `MESSAGES.warning` (use case не считает это ошибкой).
  @observable
  String? apiWarning;

  /// Из `MESSAGES.info`.
  @observable
  String? apiInfo;

  @action
  Future<void> load() async {
    setLoading(true);
    loadError = null;
    try {
      final result = await _loadKanbanIndicators();
      columnTasks = _buildColumnTasksMap(result.rows);
      apiWarning = result.warningMessage;
      apiInfo = result.infoMessage;
    } catch (e) {
      // Exception и Error в Dart разные ветки; throw может быть не тем и не другим.
      // Универсальный catch — чтобы не терять сбой в Zone.
      loadError = e.toString();
      columnTasks = null;
      apiWarning = null;
      apiInfo = null;
    } finally {
      setLoading(false);
    }
  }

  /// Имя колонки: строка с `indicator_to_mo_id == parent_id`; карточки — без строки-папки.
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
