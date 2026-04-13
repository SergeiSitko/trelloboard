import 'package:kanbanboard/features/kanban/domain/entities/kanban_column.dart';
import 'package:kanbanboard/features/kanban/domain/entities/task.dart';
import 'package:kanbanboard/features/kanban/presentation/models/kanban_board_card_ui.dart';
import 'package:kanbanboard/features/kanban/presentation/models/kanban_board_column_ui.dart';

/// Двусторонний маппинг: снимок строк API ([Task]) ↔ колонки UI ([KanbanBoardColumnUi]).
///
/// После правок в UI вызывайте [rowsFromColumns] и передавайте результат в репозиторий / кэш.
/// Регистрируется в DI ([AppModule]).
class KanbanBoardUiMapper {
  const KanbanBoardUiMapper();

  /// Домен / загрузка → колонки слева направо.
  ///
  /// [columnParentOrder] — явный порядок колонок после DnD колонок.
  /// Если `null`, порядок берётся из снимка [rows]: сначала по порядку **строк-папок** в списке, затем остальные `parent_id` по возрастанию.
  List<KanbanBoardColumnUi> columnsFromRows(
    List<Task> rows, {
    List<int>? columnParentOrder,
  }) {
    final groups = _columnGroupsFromRows(rows);
    final ordered = _orderColumnGroups(groups, columnParentOrder);
    return _toBoardColumns(ordered, rows);
  }

  /// Колонки после изменений в UI → полный список строк для [TaskRepository.persistKanbanRows].
  List<Task> rowsFromColumns(List<KanbanBoardColumnUi> columns) {
    final rows = <Task>[];
    for (final col in columns) {
      rows.add(
        Task(
          name: col.title,
          indicatorToMoId: col.parentId,
          parentId: col.parentId,
          order: col.folderRowOrder,
        ),
      );
      for (final c in col.cards) {
        rows.add(
          Task(
            name: c.name,
            indicatorToMoId: c.indicatorToMoId,
            parentId: c.parentId,
            order: c.order,
          ),
        );
      }
    }
    return rows;
  }

  /// Точечное обновление названия карточки в UI-модели (после успешного вызова репозитория).
  List<KanbanBoardColumnUi> renameCard(
    List<KanbanBoardColumnUi> columns,
    int indicatorToMoId,
    String newName,
  ) {
    final name = newName.trim();
    return [
      for (final col in columns)
        KanbanBoardColumnUi(
          parentId: col.parentId,
          title: col.title,
          folderRowOrder: col.folderRowOrder,
          cards: [
            for (final c in col.cards)
              c.indicatorToMoId == indicatorToMoId ? c.copyWith(name: name) : c,
          ],
        ),
    ];
  }

  List<KanbanBoardColumnUi> _toBoardColumns(
    List<_KanbanColumnGroup> groups,
    List<Task> allRows,
  ) {
    return [
      for (final g in groups)
        KanbanBoardColumnUi(
          parentId: g.column.parentId,
          title: g.column.name,
          folderRowOrder: _folderRowOrder(g.column.parentId, allRows),
          cards: [
            for (final t in g.tasks)
              KanbanBoardCardUi(
                indicatorToMoId: t.indicatorToMoId,
                name: t.name,
                parentId: t.parentId,
                order: t.order,
              ),
          ],
        ),
    ];
  }

  int _folderRowOrder(int parentId, List<Task> rows) {
    for (final r in rows) {
      if (r.indicatorToMoId == parentId && r.parentId == parentId) {
        return r.order;
      }
    }
    return 0;
  }

  /// Колонки домена + задачи в колонке; порядок в списке = порядок на доске.
  List<_KanbanColumnGroup> _columnGroupsFromRows(List<Task> rows) {
    if (rows.isEmpty) {
      return const [];
    }
    final parentIds = _columnParentIdsInSnapshotOrder(rows);
    return [
      for (final p in parentIds)
        _KanbanColumnGroup(
          column: KanbanColumn(
            parentId: p,
            name: _columnTitleForParentId(p, rows),
          ),
          tasks:
              rows
                  .where((t) => t.parentId == p && t.indicatorToMoId != p)
                  .toList()
                ..sort((a, b) => a.order.compareTo(b.order)),
        ),
    ];
  }

  List<_KanbanColumnGroup> _orderColumnGroups(
    List<_KanbanColumnGroup> groups,
    List<int>? parentOrder,
  ) {
    if (parentOrder == null || parentOrder.isEmpty) {
      return groups;
    }
    int rank(int pid) {
      final i = parentOrder.indexOf(pid);
      return i >= 0 ? i : 1000000 + pid;
    }

    final sorted = List<_KanbanColumnGroup>.from(groups)
      ..sort((a, b) => rank(a.column.parentId).compareTo(rank(b.column.parentId)));
    return sorted;
  }

  String _columnTitleForParentId(int parentId, List<Task> rows) {
    for (final r in rows) {
      if (r.indicatorToMoId == parentId) {
        return r.name;
      }
    }
    return 'Колонка $parentId';
  }

  /// Порядок колонок слева направо: как в [rowsFromColumns] — сначала строки-папки по мере появления в [rows], потом недостающие parent_id.
  List<int> _columnParentIdsInSnapshotOrder(List<Task> rows) {
    final seen = <int>{};
    final ordered = <int>[];
    for (final r in rows) {
      if (r.indicatorToMoId == r.parentId && seen.add(r.parentId)) {
        ordered.add(r.parentId);
      }
    }
    final allParents = rows.map((e) => e.parentId).toSet();
    final missing = allParents.difference(seen).toList()..sort();
    return [...ordered, ...missing];
  }
}

/// Доменная группа «колонка + её карточки» в порядке отображения (без привязки к [Map]).
class _KanbanColumnGroup {
  const _KanbanColumnGroup({
    required this.column,
    required this.tasks,
  });

  final KanbanColumn column;
  final List<Task> tasks;
}
