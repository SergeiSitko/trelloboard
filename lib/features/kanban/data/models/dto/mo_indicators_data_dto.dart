// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:kanbanboard/features/kanban/data/models/dto/indicator_row_dto.dart';

part 'mo_indicators_data_dto.freezed.dart';
part 'mo_indicators_data_dto.g.dart';

@freezed
class MoIndicatorsDataDto with _$MoIndicatorsDataDto {
  const factory MoIndicatorsDataDto({
    int? page,
    @JsonKey(name: 'pages_count') int? pagesCount,
    @JsonKey(name: 'rows_count') int? rowsCount,
    @JsonKey(name: 'rows_total_count') int? rowsTotalCount,
    required List<IndicatorRowDto> rows,
  }) = _MoIndicatorsDataDto;

  factory MoIndicatorsDataDto.fromJson(Map<String, dynamic> json) =>
      _$MoIndicatorsDataDtoFromJson(json);
}
