// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:kanbanboard/core/base/base_store.dart';
import 'package:kanbanboard/core/base/ui_message_models.dart';
import 'package:kanbanboard/features/kanban/domain/use_cases/load_kanban_use_case.dart';
import 'package:kanbanboard/features/kanban/domain/use_cases/change_task_order_use_case.dart';
import 'package:kanbanboard/features/kanban/domain/use_cases/update_kanban_task_name_use_case.dart';
import 'package:kanbanboard/features/kanban/presentation/load_failure_message.dart';
import 'package:kanbanboard/features/kanban/presentation/mappers/kanban_board_ui_mapper.dart';
import 'package:kanbanboard/features/kanban/presentation/models/kanban_board.dart';
import 'package:kanbanboard/features/kanban/presentation/models/kanban_board_card.dart';
import 'package:mobx/mobx.dart';

part 'kanban_feed_store.g.dart';

class KanbanFeedStore = _KanbanFeedStore with _$KanbanFeedStore;

abstract class _KanbanFeedStore extends BaseStore with Store {
  _KanbanFeedStore(
    this._loadKanban,
    this._updateTaskName,
    this._changeTaskOrder,
    this._boardUiMapper,
  );

  final LoadKanbanUseCase _loadKanban;
  final UpdateKanbanTaskNameUseCase _updateTaskName;
  final ChangeTaskOrderUseCase _changeTaskOrder;
  final KanbanBoardUiMapper _boardUiMapper;

  @observable
  KanbanBoard? board;

  @action
  Future<void> load() async {
    setLoading(true);
    try {
      final result = await _loadKanban();
      board = _boardUiMapper.fromDomain(result.rows.toList());
    } on Exception catch (e) {
      showSnackBar(
        message: kanbanLoadFailureMessage(e),
        type: SnackBarType.error,
      );
    } catch (e) {
      showSnackBar(
        message: kanbanLoadFailureMessage(Exception('$e')),
        type: SnackBarType.error,
      );
    } finally {
      setLoading(false);
    }
  }

  @action
  Future<void> updateTaskName(int indicatorToMoId, String newName) async {
    final name = newName.trim();
    if (name.isEmpty) return;
    final previous = board;
    if (previous == null) return;
    board = _boardUiMapper.renameCard(previous, indicatorToMoId, name);
    unawaited(_syncTaskNameWithServer(indicatorToMoId, name));
  }

  Future<void> _syncTaskNameWithServer(int indicatorToMoId, String name) async {
    try {
      await _updateTaskName(indicatorToMoId, name);
    } on Exception catch (e) {
      showSnackBar(
        message: kanbanLoadFailureMessage(e),
        type: SnackBarType.error,
      );
    } catch (e) {
      showSnackBar(
        message: kanbanLoadFailureMessage(Exception('$e')),
        type: SnackBarType.error,
      );
    }
  }

  @action
  void reorderBoardColumns(int oldIndex, int newIndex) {
    final current = board;
    if (current == null) return;
    final cols = List<KanbanBoardColumn>.from(current.columns);
    final item = cols.removeAt(oldIndex);
    cols.insert(newIndex, item);
    board = KanbanBoard(columns: cols);
    unawaited(_persistRowsAfterColumnReorder());
  }

  Future<void> _persistRowsAfterColumnReorder() async {
    try {
      await _changeTaskOrder(_boardUiMapper.toDomain(board!));
    } on Exception catch (e) {
      showSnackBar(
        message: kanbanLoadFailureMessage(e),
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
    final current = board;
    if (current == null) return;
    final columnList = current.columns;

    final working = [
      for (final col in columnList)
        List<KanbanBoardCard>.from(col.cards),
    ];

    final moved = working[oldListIndex].removeAt(oldItemIndex);
    final targetParentId = columnList[newListIndex].parentId;
    working[newListIndex].insert(
      newItemIndex,
      moved.copyWith(parentId: targetParentId),
    );

    final newColumns = [
      for (var i = 0; i < columnList.length; i++)
        KanbanBoardColumn(
          parentId: columnList[i].parentId,
          title: columnList[i].title,
          folderRowOrder: columnList[i].folderRowOrder,
          cards: [
            for (var j = 0; j < working[i].length; j++)
              working[i][j].copyWith(
                parentId: columnList[i].parentId,
                order: j,
              ),
          ],
        ),
    ];

    board = KanbanBoard(columns: newColumns);

    try {
      await _changeTaskOrder(_boardUiMapper.toDomain(board!));
    } on Exception catch (e) {
      showSnackBar(
        message: kanbanLoadFailureMessage(e),
        type: SnackBarType.error,
      );
    } catch (e) {
      showSnackBar(
        message: kanbanLoadFailureMessage(Exception('$e')),
        type: SnackBarType.error,
      );
    }
  }
}
