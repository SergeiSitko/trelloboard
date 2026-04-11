// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'indicator_row_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IndicatorRowDtoImpl _$$IndicatorRowDtoImplFromJson(
  Map<String, dynamic> json,
) => _$IndicatorRowDtoImpl(
  name: json['name'] as String,
  indicatorToMoId: (json['indicator_to_mo_id'] as num).toInt(),
  parentId: (json['parent_id'] as num).toInt(),
  order: (json['order'] as num).toInt(),
);

Map<String, dynamic> _$$IndicatorRowDtoImplToJson(
  _$IndicatorRowDtoImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'indicator_to_mo_id': instance.indicatorToMoId,
  'parent_id': instance.parentId,
  'order': instance.order,
};
