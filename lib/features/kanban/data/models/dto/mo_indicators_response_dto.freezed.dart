// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mo_indicators_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MoIndicatorsResponseDto _$MoIndicatorsResponseDtoFromJson(
  Map<String, dynamic> json,
) {
  return _MoIndicatorsResponseDto.fromJson(json);
}

/// @nodoc
mixin _$MoIndicatorsResponseDto {
  @JsonKey(name: 'MESSAGES')
  KpiMessagesDto get messages => throw _privateConstructorUsedError;
  @JsonKey(name: 'DATA')
  MoIndicatorsDataDto? get data => throw _privateConstructorUsedError;

  /// Serializes this MoIndicatorsResponseDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MoIndicatorsResponseDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MoIndicatorsResponseDtoCopyWith<MoIndicatorsResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MoIndicatorsResponseDtoCopyWith<$Res> {
  factory $MoIndicatorsResponseDtoCopyWith(
    MoIndicatorsResponseDto value,
    $Res Function(MoIndicatorsResponseDto) then,
  ) = _$MoIndicatorsResponseDtoCopyWithImpl<$Res, MoIndicatorsResponseDto>;
  @useResult
  $Res call({
    @JsonKey(name: 'MESSAGES') KpiMessagesDto messages,
    @JsonKey(name: 'DATA') MoIndicatorsDataDto? data,
  });

  $KpiMessagesDtoCopyWith<$Res> get messages;
  $MoIndicatorsDataDtoCopyWith<$Res>? get data;
}

/// @nodoc
class _$MoIndicatorsResponseDtoCopyWithImpl<
  $Res,
  $Val extends MoIndicatorsResponseDto
>
    implements $MoIndicatorsResponseDtoCopyWith<$Res> {
  _$MoIndicatorsResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MoIndicatorsResponseDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? messages = null, Object? data = freezed}) {
    return _then(
      _value.copyWith(
            messages:
                null == messages
                    ? _value.messages
                    : messages // ignore: cast_nullable_to_non_nullable
                        as KpiMessagesDto,
            data:
                freezed == data
                    ? _value.data
                    : data // ignore: cast_nullable_to_non_nullable
                        as MoIndicatorsDataDto?,
          )
          as $Val,
    );
  }

  /// Create a copy of MoIndicatorsResponseDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $KpiMessagesDtoCopyWith<$Res> get messages {
    return $KpiMessagesDtoCopyWith<$Res>(_value.messages, (value) {
      return _then(_value.copyWith(messages: value) as $Val);
    });
  }

  /// Create a copy of MoIndicatorsResponseDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MoIndicatorsDataDtoCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $MoIndicatorsDataDtoCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MoIndicatorsResponseDtoImplCopyWith<$Res>
    implements $MoIndicatorsResponseDtoCopyWith<$Res> {
  factory _$$MoIndicatorsResponseDtoImplCopyWith(
    _$MoIndicatorsResponseDtoImpl value,
    $Res Function(_$MoIndicatorsResponseDtoImpl) then,
  ) = __$$MoIndicatorsResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'MESSAGES') KpiMessagesDto messages,
    @JsonKey(name: 'DATA') MoIndicatorsDataDto? data,
  });

  @override
  $KpiMessagesDtoCopyWith<$Res> get messages;
  @override
  $MoIndicatorsDataDtoCopyWith<$Res>? get data;
}

/// @nodoc
class __$$MoIndicatorsResponseDtoImplCopyWithImpl<$Res>
    extends
        _$MoIndicatorsResponseDtoCopyWithImpl<
          $Res,
          _$MoIndicatorsResponseDtoImpl
        >
    implements _$$MoIndicatorsResponseDtoImplCopyWith<$Res> {
  __$$MoIndicatorsResponseDtoImplCopyWithImpl(
    _$MoIndicatorsResponseDtoImpl _value,
    $Res Function(_$MoIndicatorsResponseDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MoIndicatorsResponseDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? messages = null, Object? data = freezed}) {
    return _then(
      _$MoIndicatorsResponseDtoImpl(
        messages:
            null == messages
                ? _value.messages
                : messages // ignore: cast_nullable_to_non_nullable
                    as KpiMessagesDto,
        data:
            freezed == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                    as MoIndicatorsDataDto?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MoIndicatorsResponseDtoImpl implements _MoIndicatorsResponseDto {
  const _$MoIndicatorsResponseDtoImpl({
    @JsonKey(name: 'MESSAGES') required this.messages,
    @JsonKey(name: 'DATA') this.data,
  });

  factory _$MoIndicatorsResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$MoIndicatorsResponseDtoImplFromJson(json);

  @override
  @JsonKey(name: 'MESSAGES')
  final KpiMessagesDto messages;
  @override
  @JsonKey(name: 'DATA')
  final MoIndicatorsDataDto? data;

  @override
  String toString() {
    return 'MoIndicatorsResponseDto(messages: $messages, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MoIndicatorsResponseDtoImpl &&
            (identical(other.messages, messages) ||
                other.messages == messages) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, messages, data);

  /// Create a copy of MoIndicatorsResponseDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MoIndicatorsResponseDtoImplCopyWith<_$MoIndicatorsResponseDtoImpl>
  get copyWith => __$$MoIndicatorsResponseDtoImplCopyWithImpl<
    _$MoIndicatorsResponseDtoImpl
  >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MoIndicatorsResponseDtoImplToJson(this);
  }
}

abstract class _MoIndicatorsResponseDto implements MoIndicatorsResponseDto {
  const factory _MoIndicatorsResponseDto({
    @JsonKey(name: 'MESSAGES') required final KpiMessagesDto messages,
    @JsonKey(name: 'DATA') final MoIndicatorsDataDto? data,
  }) = _$MoIndicatorsResponseDtoImpl;

  factory _MoIndicatorsResponseDto.fromJson(Map<String, dynamic> json) =
      _$MoIndicatorsResponseDtoImpl.fromJson;

  @override
  @JsonKey(name: 'MESSAGES')
  KpiMessagesDto get messages;
  @override
  @JsonKey(name: 'DATA')
  MoIndicatorsDataDto? get data;

  /// Create a copy of MoIndicatorsResponseDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MoIndicatorsResponseDtoImplCopyWith<_$MoIndicatorsResponseDtoImpl>
  get copyWith => throw _privateConstructorUsedError;
}
