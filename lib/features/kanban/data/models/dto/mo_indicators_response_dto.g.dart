// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mo_indicators_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MoIndicatorsResponseDtoImpl _$$MoIndicatorsResponseDtoImplFromJson(
  Map<String, dynamic> json,
) => _$MoIndicatorsResponseDtoImpl(
  messages: KpiMessagesDto.fromJson(json['MESSAGES'] as Map<String, dynamic>),
  data:
      json['DATA'] == null
          ? null
          : MoIndicatorsDataDto.fromJson(json['DATA'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$MoIndicatorsResponseDtoImplToJson(
  _$MoIndicatorsResponseDtoImpl instance,
) => <String, dynamic>{'MESSAGES': instance.messages, 'DATA': instance.data};
