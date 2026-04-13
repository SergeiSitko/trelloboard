import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:kanbanboard/features/kanban/presentation/models/kanban_board_card.dart';

part 'kanban_board.freezed.dart';

@freezed
class KanbanBoard with _$KanbanBoard {
  const factory KanbanBoard({
    required List<KanbanBoardColumn> columns,
  }) = _KanbanBoard;
}

@freezed
class KanbanBoardColumn with _$KanbanBoardColumn {
  const factory KanbanBoardColumn({
    required int parentId,
    required String title,
    required List<KanbanBoardCard> cards,
    @Default(0) int folderRowOrder,
  }) = _KanbanBoardColumn;
}
