// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'indicator_row_dto.freezed.dart';
part 'indicator_row_dto.g.dart';

@freezed
class IndicatorRowDto with _$IndicatorRowDto {
  const factory IndicatorRowDto({
    required String name,
    @JsonKey(name: 'indicator_to_mo_id') required int indicatorToMoId,
    @JsonKey(name: 'parent_id') required int parentId,
    required int order,
  }) = _IndicatorRowDto;

  factory IndicatorRowDto.fromJson(Map<String, dynamic> json) =>
      _$IndicatorRowDtoFromJson(json);
}
