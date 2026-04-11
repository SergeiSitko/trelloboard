// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kpi_messages_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$KpiMessagesDtoImpl _$$KpiMessagesDtoImplFromJson(Map<String, dynamic> json) =>
    _$KpiMessagesDtoImpl(
      error: json['error'] as String?,
      warning: json['warning'] as String?,
      info: json['info'] as String?,
    );

Map<String, dynamic> _$$KpiMessagesDtoImplToJson(
  _$KpiMessagesDtoImpl instance,
) => <String, dynamic>{
  'error': instance.error,
  'warning': instance.warning,
  'info': instance.info,
};
