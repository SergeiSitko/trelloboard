import 'package:kanbanboard/features/kanban/data/models/dto/indicator_row_dto.dart';
import 'package:kanbanboard/features/kanban/data/models/dto/kpi_messages_dto.dart';
import 'package:kanbanboard/features/kanban/data/models/dto/mo_indicators_response_dto.dart';
import 'package:kanbanboard/features/kanban/domain/entities/kanban_page.dart';
import 'package:kanbanboard/features/kanban/domain/entities/kpi_api_messages.dart';
import 'package:kanbanboard/features/kanban/domain/entities/task.dart';

class TaskMapper {
  KanbanPageEntity toDomain(MoIndicatorsResponseDto dto) {
    final data = dto.data;
    final rows = data?.rows.map(_rowToDomain).toList() ?? const <TaskEntity>[];

    return KanbanPageEntity(
      apiMessages: _messagesToDomain(dto.messages),
      rows: rows,
      page: data?.page,
      pagesCount: data?.pagesCount,
      rowsCount: data?.rowsCount,
      rowsTotalCount: data?.rowsTotalCount,
    );
  }

  KpiApiMessagesEntity _messagesToDomain(KpiMessagesDto dto) {
    return KpiApiMessagesEntity(
      error: dto.error,
      warning: dto.warning,
      info: dto.info,
    );
  }

  TaskEntity _rowToDomain(IndicatorRowDto dto) {
    return rowToTask(dto);
  }

  TaskEntity rowToTask(IndicatorRowDto dto) {
    return TaskEntity(
      name: dto.name,
      indicatorToMoId: dto.indicatorToMoId,
      parentId: dto.parentId,
      order: dto.order,
    );
  }

  IndicatorRowDto taskToDto(TaskEntity task) {
    return IndicatorRowDto(
      name: task.name,
      indicatorToMoId: task.indicatorToMoId,
      parentId: task.parentId,
      order: task.order,
    );
  }
}
