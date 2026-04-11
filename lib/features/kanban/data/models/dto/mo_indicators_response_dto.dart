// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:kanbanboard/features/kanban/data/models/dto/kpi_messages_dto.dart';
import 'package:kanbanboard/features/kanban/data/models/dto/mo_indicators_data_dto.dart';

part 'mo_indicators_response_dto.freezed.dart';
part 'mo_indicators_response_dto.g.dart';

@freezed
class MoIndicatorsResponseDto with _$MoIndicatorsResponseDto {
  const factory MoIndicatorsResponseDto({
    @JsonKey(name: 'MESSAGES') required KpiMessagesDto messages,
    @JsonKey(name: 'DATA') MoIndicatorsDataDto? data,
  }) = _MoIndicatorsResponseDto;

  factory MoIndicatorsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$MoIndicatorsResponseDtoFromJson(json);
}
