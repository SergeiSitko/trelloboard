import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:kanbanboard/features/kanban/domain/entities/kpi_api_messages.dart';
import 'package:kanbanboard/features/kanban/domain/entities/task.dart';

part 'kanban_page.freezed.dart';

@freezed
class KanbanPageEntity with _$KanbanPageEntity {
  const factory KanbanPageEntity({
    required KpiApiMessagesEntity apiMessages,
    required List<TaskEntity> rows,
    int? page,
    int? pagesCount,
    int? rowsCount,
    int? rowsTotalCount,
  }) = _KanbanPageEntity;
}
