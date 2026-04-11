import 'package:kanbanboard/features/kanban/data/constants/indicators_request_field_names.dart';

/// Параметры form-data для `get_mo_indicators` (data layer, не domain).
class KanbanIndicatorsQuery {
  const KanbanIndicatorsQuery({
    required this.periodStart,
    required this.periodEnd,
    required this.periodKey,
    required this.requestedMoId,
    required this.behaviourKey,
    required this.withResult,
    required this.responseFields,
    required this.authUserId,
  });

  /// Значения из тестового задания KPI-DRIVE (dev).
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

  final String periodStart;
  final String periodEnd;
  final String periodKey;
  final int requestedMoId;
  final String behaviourKey;
  final bool withResult;
  final String responseFields;
  final int authUserId;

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
