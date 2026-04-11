// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kanban_feed_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$KanbanFeedStore on _KanbanFeedStore, Store {
  late final _$columnTasksAtom = Atom(
    name: '_KanbanFeedStore.columnTasks',
    context: context,
  );

  @override
  Map<KanbanColumn, List<Task>>? get columnTasks {
    _$columnTasksAtom.reportRead();
    return super.columnTasks;
  }

  @override
  set columnTasks(Map<KanbanColumn, List<Task>>? value) {
    _$columnTasksAtom.reportWrite(value, super.columnTasks, () {
      super.columnTasks = value;
    });
  }

  late final _$apiWarningAtom = Atom(
    name: '_KanbanFeedStore.apiWarning',
    context: context,
  );

  @override
  String? get apiWarning {
    _$apiWarningAtom.reportRead();
    return super.apiWarning;
  }

  @override
  set apiWarning(String? value) {
    _$apiWarningAtom.reportWrite(value, super.apiWarning, () {
      super.apiWarning = value;
    });
  }

  late final _$apiInfoAtom = Atom(
    name: '_KanbanFeedStore.apiInfo',
    context: context,
  );

  @override
  String? get apiInfo {
    _$apiInfoAtom.reportRead();
    return super.apiInfo;
  }

  @override
  set apiInfo(String? value) {
    _$apiInfoAtom.reportWrite(value, super.apiInfo, () {
      super.apiInfo = value;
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

  @override
  String toString() {
    return '''
columnTasks: ${columnTasks},
apiWarning: ${apiWarning},
apiInfo: ${apiInfo}
    ''';
  }
}
