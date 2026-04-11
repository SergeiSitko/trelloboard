import 'package:freezed_annotation/freezed_annotation.dart';

part 'kanban_column.freezed.dart';

/// Колонка канбана: `parent_id` с API и отображаемое имя (строка-папка в `rows`, иначе запасной текст).
@freezed
class KanbanColumn with _$KanbanColumn {
  const factory KanbanColumn({
    required int parentId,
    required String name,
  }) = _KanbanColumn;
}
