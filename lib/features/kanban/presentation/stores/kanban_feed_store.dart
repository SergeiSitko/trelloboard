// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:kanbanboard/core/base/base_store.dart';
import 'package:kanbanboard/core/base/ui_message_models.dart';
import 'package:kanbanboard/features/kanban/domain/repositories/task_repository.dart';
import 'package:kanbanboard/features/kanban/domain/use_cases/load_kanban_use_case.dart';
import 'package:kanbanboard/features/kanban/presentation/load_failure_message.dart';
import 'package:kanbanboard/features/kanban/presentation/mappers/kanban_board_ui_mapper.dart';
import 'package:kanbanboard/features/kanban/presentation/models/kanban_board_card_ui.dart';
import 'package:kanbanboard/features/kanban/presentation/models/kanban_board_column_ui.dart';
import 'package:mobx/mobx.dart';

part 'kanban_feed_store.g.dart';

class KanbanFeedStore = _KanbanFeedStore with _$KanbanFeedStore;

abstract class _KanbanFeedStore extends BaseStore with Store {
  _KanbanFeedStore(
    this._loadKanban,
    this._repository,
    this._boardUiMapper,
  );

  final LoadKanbanUseCase _loadKanban;
  final TaskRepository _repository;
  final KanbanBoardUiMapper _boardUiMapper;

  /// `null` — ещё не загружали; иначе порядок слева направо. Обратно в домен — [KanbanBoardUiMapper.rowsFromColumns].
  @observable
  List<KanbanBoardColumnUi>? columns;

  @action
  Future<void> load() async {
    setLoading(true);
    try {
      final result = await _loadKanban();
      columns = _boardUiMapper.columnsFromRows(result.rows.toList());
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

  @action
  Future<void> updateTaskName(int indicatorToMoId, String newName) async {
    final current = columns;
    if (current == null) return;
    final name = newName.trim();
    if (name.isEmpty) return;
    try {
      await _repository.updateTaskName(indicatorToMoId, name);
      columns = _boardUiMapper.renameCard(current, indicatorToMoId, name);
    } catch (e) {
      final ex = e is Exception ? e : Exception(e.toString());
      showSnackBar(
        message: kanbanLoadFailureMessage(ex),
        type: SnackBarType.error,
      );
    }
  }

  @action
  void reorderBoardColumns(int oldIndex, int newIndex) {
    final current = columns;
    if (current == null) return;
    final cols = List<KanbanBoardColumnUi>.from(current);
    final item = cols.removeAt(oldIndex);
    cols.insert(newIndex, item);
    columns = cols;
    unawaited(_persistRowsAfterColumnReorder());
  }

  Future<void> _persistRowsAfterColumnReorder() async {
    try {
      await _repository.persistKanbanRows(_boardUiMapper.rowsFromColumns(columns!));
    } catch (e) {
      final ex = e is Exception ? e : Exception(e.toString());
      showSnackBar(
        message: kanbanLoadFailureMessage(ex),
        type: SnackBarType.error,
      );
    }
  }

  @action
  Future<void> reorderTaskAfterDrag({
    required int oldItemIndex,
    required int oldListIndex,
    required int newItemIndex,
    required int newListIndex,
  }) async {
    final current = columns;
    if (current == null) return;

    final working = [
      for (final col in current)
        List<KanbanBoardCardUi>.from(col.cards),
    ];

    final moved = working[oldListIndex].removeAt(oldItemIndex);
    final targetParentId = current[newListIndex].parentId;
    working[newListIndex].insert(
      newItemIndex,
      moved.copyWith(parentId: targetParentId),
    );

    final newColumns = [
      for (var i = 0; i < current.length; i++)
        KanbanBoardColumnUi(
          parentId: current[i].parentId,
          title: current[i].title,
          folderRowOrder: current[i].folderRowOrder,
          cards: [
            for (var j = 0; j < working[i].length; j++)
              working[i][j].copyWith(
                parentId: current[i].parentId,
                order: j,
              ),
          ],
        ),
    ];

    columns = newColumns;

    try {
      await _repository.persistKanbanRows(_boardUiMapper.rowsFromColumns(columns!));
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
