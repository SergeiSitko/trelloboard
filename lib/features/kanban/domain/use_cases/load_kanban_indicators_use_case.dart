import 'package:kanbanboard/core/extensions/nullable_string.dart';
import 'package:kanbanboard/features/kanban/domain/entities/kpi_api_messages.dart';
import 'package:kanbanboard/features/kanban/domain/exceptions/kanban_api_exception.dart';
import 'package:kanbanboard/features/kanban/domain/kanban_feed_load_result.dart';
import 'package:kanbanboard/features/kanban/domain/repositories/indicators_repository.dart';

class LoadKanbanIndicatorsUseCase {
  LoadKanbanIndicatorsUseCase(this._repository);

  final IndicatorsRepository _repository;

  /// [KanbanApiException] — в [KpiApiMessages.error] непустой текст: загрузку не считаем успешной.
  /// [warning] / [info] — не блокируют данные; отдаём в [KanbanFeedLoadResult] для баннера/подсказки.
  Future<KanbanFeedLoadResult> call() async {
    final page = await _repository.loadIndicators();
    final msg = page.apiMessages;
    if (msg.hasError) {
      throw KanbanApiException(msg.error!.trim());
    }
    return KanbanFeedLoadResult(
      rows: page.rows,
      warningMessage: msg.warning.nullIfBlank,
      infoMessage: msg.info.nullIfBlank,
    );
  }
}
