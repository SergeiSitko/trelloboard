import 'package:freezed_annotation/freezed_annotation.dart';

part 'kpi_api_messages.freezed.dart';

@freezed
class KpiApiMessagesEntity with _$KpiApiMessagesEntity {
  const factory KpiApiMessagesEntity({
    String? error,
    String? warning,
    String? info,
  }) = _KpiApiMessagesEntity;
}

extension KpiApiMessagesEntityX on KpiApiMessagesEntity {
  bool get hasError => error != null && error!.trim().isNotEmpty;
}
