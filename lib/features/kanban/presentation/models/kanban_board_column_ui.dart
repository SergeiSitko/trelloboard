import 'package:kanbanboard/features/kanban/presentation/models/kanban_board_card_ui.dart';

/// Колонка канбана в presentation: порядок в [List] = слева направо на доске.
class KanbanBoardColumnUi {
  const KanbanBoardColumnUi({
    required this.parentId,
    required this.title,
    required this.cards,
    this.folderRowOrder = 0,
  });

  /// Id колонки в данных API (`parent_id` / папка).
  final int parentId;

  final String title;

  final List<KanbanBoardCardUi> cards;

  /// Порядок строки-папки в снимке API (уходит в [KanbanBoardUiMapper.rowsFromColumns]).
  final int folderRowOrder;

  KanbanBoardColumnUi copyWith({
    int? parentId,
    String? title,
    List<KanbanBoardCardUi>? cards,
    int? folderRowOrder,
  }) {
    return KanbanBoardColumnUi(
      parentId: parentId ?? this.parentId,
      title: title ?? this.title,
      cards: cards ?? this.cards,
      folderRowOrder: folderRowOrder ?? this.folderRowOrder,
    );
  }
}
