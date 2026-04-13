import 'package:freezed_annotation/freezed_annotation.dart';

part 'kanban_board_card.freezed.dart';

@freezed
class KanbanBoardCard with _$KanbanBoardCard {
  const factory KanbanBoardCard({
    required int indicatorToMoId,
    required String name,
    required int parentId,
    required int order,
  }) = _KanbanBoardCard;
}
