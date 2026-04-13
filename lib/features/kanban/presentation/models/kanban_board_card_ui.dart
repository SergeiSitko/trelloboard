/// Карточка канбана в presentation — только данные для UI/DnD (без domain [Task]).
class KanbanBoardCardUi {
  const KanbanBoardCardUi({
    required this.indicatorToMoId,
    required this.name,
    required this.parentId,
    required this.order,
  });

  final int indicatorToMoId;
  final String name;
  final int parentId;
  final int order;

  KanbanBoardCardUi copyWith({
    int? indicatorToMoId,
    String? name,
    int? parentId,
    int? order,
  }) {
    return KanbanBoardCardUi(
      indicatorToMoId: indicatorToMoId ?? this.indicatorToMoId,
      name: name ?? this.name,
      parentId: parentId ?? this.parentId,
      order: order ?? this.order,
    );
  }
}
