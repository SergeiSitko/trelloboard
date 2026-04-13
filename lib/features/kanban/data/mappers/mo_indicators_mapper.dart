import 'package:kanbanboard/features/kanban/data/models/dto/indicator_row_dto.dart';
import 'package:kanbanboard/features/kanban/data/models/dto/kpi_messages_dto.dart';
import 'package:kanbanboard/features/kanban/data/models/dto/mo_indicators_response_dto.dart';
import 'package:kanbanboard/features/kanban/domain/entities/kanban_page.dart';
import 'package:kanbanboard/features/kanban/domain/entities/kpi_api_messages.dart';
import 'package:kanbanboard/features/kanban/domain/entities/task.dart';

/// DTO → domain (freezed).
class MoIndicatorsMapper {
  KanbanPage toDomain(MoIndicatorsResponseDto dto) {
    final data = dto.data;
    final rows = data?.rows.map(_rowToDomain).toList() ?? const <Task>[];

    return KanbanPage(
      apiMessages: _messagesToDomain(dto.messages),
      rows: rows,
      page: data?.page,
      pagesCount: data?.pagesCount,
      rowsCount: data?.rowsCount,
      rowsTotalCount: data?.rowsTotalCount,
    );
  }

  KpiApiMessages _messagesToDomain(KpiMessagesDto dto) {
    return KpiApiMessages(
      error: dto.error,
      warning: dto.warning,
      info: dto.info,
    );
  }

  Task _rowToDomain(IndicatorRowDto dto) {
    return rowToTask(dto);
  }

  Task rowToTask(IndicatorRowDto dto) {
    return Task(
      name: dto.name,
      indicatorToMoId: dto.indicatorToMoId,
      parentId: dto.parentId,
      order: dto.order,
    );
  }

  IndicatorRowDto taskToDto(Task task) {
    return IndicatorRowDto(
      name: task.name,
      indicatorToMoId: task.indicatorToMoId,
      parentId: task.parentId,
      order: task.order,
    );
  }
}
