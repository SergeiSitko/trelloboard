// ignore_for_file: invalid_annotation_target — @JsonKey на factory-параметрах freezed

import 'package:freezed_annotation/freezed_annotation.dart';

part 'kpi_messages_dto.freezed.dart';
part 'kpi_messages_dto.g.dart';

@freezed
class KpiMessagesDto with _$KpiMessagesDto {
  const factory KpiMessagesDto({
    String? error,
    String? warning,
    String? info,
  }) = _KpiMessagesDto;

  factory KpiMessagesDto.fromJson(Map<String, dynamic> json) =>
      _$KpiMessagesDtoFromJson(json);
}

extension KpiMessagesDtoX on KpiMessagesDto {
  bool get hasServerError => error != null && error!.trim().isNotEmpty;
}
