// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kanban_feed_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$KanbanFeedStore on _KanbanFeedStore, Store {
  late final _$columnsAtom = Atom(
    name: '_KanbanFeedStore.columns',
    context: context,
  );

  @override
  List<KanbanBoardColumnUi>? get columns {
    _$columnsAtom.reportRead();
    return super.columns;
  }

  @override
  set columns(List<KanbanBoardColumnUi>? value) {
    _$columnsAtom.reportWrite(value, super.columns, () {
      super.columns = value;
    });
  }

  late final _$loadAsyncAction = AsyncAction(
    '_KanbanFeedStore.load',
    context: context,
  );

  @override
  Future<void> load() {
    return _$loadAsyncAction.run(() => super.load());
  }

  late final _$updateTaskNameAsyncAction = AsyncAction(
    '_KanbanFeedStore.updateTaskName',
    context: context,
  );

  @override
  Future<void> updateTaskName(int indicatorToMoId, String newName) {
    return _$updateTaskNameAsyncAction.run(
      () => super.updateTaskName(indicatorToMoId, newName),
    );
  }

  late final _$reorderTaskAfterDragAsyncAction = AsyncAction(
    '_KanbanFeedStore.reorderTaskAfterDrag',
    context: context,
  );

  @override
  Future<void> reorderTaskAfterDrag({
    required int oldItemIndex,
    required int oldListIndex,
    required int newItemIndex,
    required int newListIndex,
  }) {
    return _$reorderTaskAfterDragAsyncAction.run(
      () => super.reorderTaskAfterDrag(
        oldItemIndex: oldItemIndex,
        oldListIndex: oldListIndex,
        newItemIndex: newItemIndex,
        newListIndex: newListIndex,
      ),
    );
  }

  late final _$reorderCardAsyncAction = AsyncAction(
    '_KanbanFeedStore.reorderCard',
    context: context,
  );

  @override
  Future<void> reorderCard({
    required int indicatorToMoId,
    required int parentId,
    required int order,
  }) {
    return _$reorderCardAsyncAction.run(
      () => super.reorderCard(
        indicatorToMoId: indicatorToMoId,
        parentId: parentId,
        order: order,
      ),
    );
  }

  late final _$createTaskAsyncAction = AsyncAction(
    '_KanbanFeedStore.createTask',
    context: context,
  );

  @override
  Future<void> createTask({required String name, required int parentId}) {
    return _$createTaskAsyncAction.run(
      () => super.createTask(name: name, parentId: parentId),
    );
  }

  late final _$_KanbanFeedStoreActionController = ActionController(
    name: '_KanbanFeedStore',
    context: context,
  );

  @override
  void reorderBoardColumns(int oldIndex, int newIndex) {
    final _$actionInfo = _$_KanbanFeedStoreActionController.startAction(
      name: '_KanbanFeedStore.reorderBoardColumns',
    );
    try {
      return super.reorderBoardColumns(oldIndex, newIndex);
    } finally {
      _$_KanbanFeedStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
columns: ${columns}
    ''';
  }
}
