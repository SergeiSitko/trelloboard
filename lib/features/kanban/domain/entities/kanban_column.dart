import 'package:freezed_annotation/freezed_annotation.dart';

part 'kanban_column.freezed.dart';

@freezed
class KanbanColumnEntity with _$KanbanColumnEntity {
  const factory KanbanColumnEntity({
    required int parentId,
    required String name,
  }) = _KanbanColumnEntity;
}
