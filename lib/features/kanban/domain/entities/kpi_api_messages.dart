import 'package:freezed_annotation/freezed_annotation.dart';

part 'kpi_api_messages.freezed.dart';

/// Сообщения KPI в ответе API (`MESSAGES.error` / `warning` / `info`).
@freezed
class KpiApiMessages with _$KpiApiMessages {
  const factory KpiApiMessages({
    String? error,
    String? warning,
    String? info,
  }) = _KpiApiMessages;
}

extension KpiApiMessagesX on KpiApiMessages {
  bool get hasError => error != null && error!.trim().isNotEmpty;
}
