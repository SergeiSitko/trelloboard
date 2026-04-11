import 'package:kanbanboard/features/kanban/domain/entities/kanban_page.dart';

abstract class IndicatorsRepository {
  Future<KanbanPage> loadIndicators();
}
