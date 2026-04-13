import 'package:kanbanboard/features/kanban/domain/entities/kanban_column.dart';
import 'package:kanbanboard/features/kanban/domain/entities/task.dart';
import 'package:kanbanboard/features/kanban/presentation/models/kanban_board.dart';
import 'package:kanbanboard/features/kanban/presentation/models/kanban_board_card.dart';

class KanbanBoardUiMapper {
  const KanbanBoardUiMapper();

  KanbanBoard fromDomain(
    List<TaskEntity> rows, {
    List<int>? columnParentOrder,
  }) {
    final groups = _columnGroupsFromRows(rows);
    final ordered = _orderColumnGroups(groups, columnParentOrder);
    return KanbanBoard(columns: _toBoardColumns(ordered, rows));
  }

  List<TaskEntity> toDomain(KanbanBoard board) {
    final rows = <TaskEntity>[];
    for (final col in board.columns) {
      rows.add(
        TaskEntity(
          name: col.title,
          indicatorToMoId: col.parentId,
          parentId: col.parentId,
          order: col.folderRowOrder,
        ),
      );
      for (final c in col.cards) {
        rows.add(
          TaskEntity(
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

  KanbanBoard renameCard(
    KanbanBoard board,
    int indicatorToMoId,
    String newName,
  ) {
    final name = newName.trim();
    return KanbanBoard(
      columns: [
        for (final col in board.columns)
          KanbanBoardColumn(
            parentId: col.parentId,
            title: col.title,
            folderRowOrder: col.folderRowOrder,
            cards: [
              for (final c in col.cards)
                c.indicatorToMoId == indicatorToMoId ? c.copyWith(name: name) : c,
            ],
          ),
      ],
    );
  }

  List<KanbanBoardColumn> _toBoardColumns(
    List<_KanbanColumnGroup> groups,
    List<TaskEntity> allRows,
  ) {
    return [
      for (final g in groups)
        KanbanBoardColumn(
          parentId: g.column.parentId,
          title: g.column.name,
          folderRowOrder: _folderRowOrder(g.column.parentId, allRows),
          cards: [
            for (final t in g.tasks)
              KanbanBoardCard(
                indicatorToMoId: t.indicatorToMoId,
                name: t.name,
                parentId: t.parentId,
                order: t.order,
              ),
          ],
        ),
    ];
  }

  int _folderRowOrder(int parentId, List<TaskEntity> rows) {
    for (final r in rows) {
      if (r.indicatorToMoId == parentId && r.parentId == parentId) {
        return r.order;
      }
    }
    return 0;
  }

  List<_KanbanColumnGroup> _columnGroupsFromRows(List<TaskEntity> rows) {
    if (rows.isEmpty) {
      return const [];
    }
    final parentIds = _columnParentIdsInSnapshotOrder(rows);
    return [
      for (final p in parentIds)
        _KanbanColumnGroup(
          column: KanbanColumnEntity(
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

  String _columnTitleForParentId(int parentId, List<TaskEntity> rows) {
    for (final r in rows) {
      if (r.indicatorToMoId == parentId) {
        return r.name;
      }
    }
    return 'Колонка $parentId';
  }

  List<int> _columnParentIdsInSnapshotOrder(List<TaskEntity> rows) {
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

class _KanbanColumnGroup {
  const _KanbanColumnGroup({
    required this.column,
    required this.tasks,
  });

  final KanbanColumnEntity column;
  final List<TaskEntity> tasks;
}
