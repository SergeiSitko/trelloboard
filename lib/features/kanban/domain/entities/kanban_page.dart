import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:kanbanboard/features/kanban/domain/entities/kpi_api_messages.dart';
import 'package:kanbanboard/features/kanban/domain/entities/task.dart';

part 'kanban_page.freezed.dart';

/// Снимок данных для канбан-страницы после маппинга ответа `get_mo_indicators`.
@freezed
class KanbanPage with _$KanbanPage {
  const factory KanbanPage({
    required KpiApiMessages apiMessages,
    required List<Task> rows,
    int? page,
    int? pagesCount,
    int? rowsCount,
    int? rowsTotalCount,
  }) = _KanbanPage;
}
