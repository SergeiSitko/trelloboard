import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:kanbanboard/features/kanban/data/constants/indicators_request_field_names.dart';

part 'kanban_indicators_query.freezed.dart';

@freezed
class KanbanIndicatorsQuery with _$KanbanIndicatorsQuery {
  const factory KanbanIndicatorsQuery({
    required String periodStart,
    required String periodEnd,
    required String periodKey,
    required int requestedMoId,
    required String behaviourKey,
    required bool withResult,
    required String responseFields,
    required int authUserId,
  }) = _KanbanIndicatorsQuery;

  const KanbanIndicatorsQuery._();

  static const KanbanIndicatorsQuery assignmentDefault = KanbanIndicatorsQuery(
    periodStart: '2026-04-01',
    periodEnd: '2026-04-30',
    periodKey: 'month',
    requestedMoId: 42,
    behaviourKey: 'task,kpi_task',
    withResult: false,
    responseFields: 'name,indicator_to_mo_id,parent_id,order',
    authUserId: 40,
  );

  String get cacheKey => [
        'v1',
        periodStart,
        periodEnd,
        periodKey,
        requestedMoId,
        behaviourKey,
        withResult,
        responseFields,
        authUserId,
      ].join('|');

  Map<String, dynamic> toFormMap() => <String, dynamic>{
        IndicatorsRequestFieldNames.periodStart: periodStart,
        IndicatorsRequestFieldNames.periodEnd: periodEnd,
        IndicatorsRequestFieldNames.periodKey: periodKey,
        IndicatorsRequestFieldNames.requestedMoId: requestedMoId,
        IndicatorsRequestFieldNames.behaviourKey: behaviourKey,
        IndicatorsRequestFieldNames.withResult: withResult.toString(),
        IndicatorsRequestFieldNames.responseFields: responseFields,
        IndicatorsRequestFieldNames.authUserId: authUserId,
      };
}
