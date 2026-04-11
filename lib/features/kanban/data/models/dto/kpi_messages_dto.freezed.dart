// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kpi_messages_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

KpiMessagesDto _$KpiMessagesDtoFromJson(Map<String, dynamic> json) {
  return _KpiMessagesDto.fromJson(json);
}

/// @nodoc
mixin _$KpiMessagesDto {
  String? get error => throw _privateConstructorUsedError;
  String? get warning => throw _privateConstructorUsedError;
  String? get info => throw _privateConstructorUsedError;

  /// Serializes this KpiMessagesDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of KpiMessagesDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $KpiMessagesDtoCopyWith<KpiMessagesDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KpiMessagesDtoCopyWith<$Res> {
  factory $KpiMessagesDtoCopyWith(
    KpiMessagesDto value,
    $Res Function(KpiMessagesDto) then,
  ) = _$KpiMessagesDtoCopyWithImpl<$Res, KpiMessagesDto>;
  @useResult
  $Res call({String? error, String? warning, String? info});
}

/// @nodoc
class _$KpiMessagesDtoCopyWithImpl<$Res, $Val extends KpiMessagesDto>
    implements $KpiMessagesDtoCopyWith<$Res> {
  _$KpiMessagesDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of KpiMessagesDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? warning = freezed,
    Object? info = freezed,
  }) {
    return _then(
      _value.copyWith(
            error:
                freezed == error
                    ? _value.error
                    : error // ignore: cast_nullable_to_non_nullable
                        as String?,
            warning:
                freezed == warning
                    ? _value.warning
                    : warning // ignore: cast_nullable_to_non_nullable
                        as String?,
            info:
                freezed == info
                    ? _value.info
                    : info // ignore: cast_nullable_to_non_nullable
                        as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$KpiMessagesDtoImplCopyWith<$Res>
    implements $KpiMessagesDtoCopyWith<$Res> {
  factory _$$KpiMessagesDtoImplCopyWith(
    _$KpiMessagesDtoImpl value,
    $Res Function(_$KpiMessagesDtoImpl) then,
  ) = __$$KpiMessagesDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? error, String? warning, String? info});
}

/// @nodoc
class __$$KpiMessagesDtoImplCopyWithImpl<$Res>
    extends _$KpiMessagesDtoCopyWithImpl<$Res, _$KpiMessagesDtoImpl>
    implements _$$KpiMessagesDtoImplCopyWith<$Res> {
  __$$KpiMessagesDtoImplCopyWithImpl(
    _$KpiMessagesDtoImpl _value,
    $Res Function(_$KpiMessagesDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of KpiMessagesDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? warning = freezed,
    Object? info = freezed,
  }) {
    return _then(
      _$KpiMessagesDtoImpl(
        error:
            freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                    as String?,
        warning:
            freezed == warning
                ? _value.warning
                : warning // ignore: cast_nullable_to_non_nullable
                    as String?,
        info:
            freezed == info
                ? _value.info
                : info // ignore: cast_nullable_to_non_nullable
                    as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$KpiMessagesDtoImpl implements _KpiMessagesDto {
  const _$KpiMessagesDtoImpl({this.error, this.warning, this.info});

  factory _$KpiMessagesDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$KpiMessagesDtoImplFromJson(json);

  @override
  final String? error;
  @override
  final String? warning;
  @override
  final String? info;

  @override
  String toString() {
    return 'KpiMessagesDto(error: $error, warning: $warning, info: $info)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KpiMessagesDtoImpl &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.warning, warning) || other.warning == warning) &&
            (identical(other.info, info) || other.info == info));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, error, warning, info);

  /// Create a copy of KpiMessagesDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$KpiMessagesDtoImplCopyWith<_$KpiMessagesDtoImpl> get copyWith =>
      __$$KpiMessagesDtoImplCopyWithImpl<_$KpiMessagesDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$KpiMessagesDtoImplToJson(this);
  }
}

abstract class _KpiMessagesDto implements KpiMessagesDto {
  const factory _KpiMessagesDto({
    final String? error,
    final String? warning,
    final String? info,
  }) = _$KpiMessagesDtoImpl;

  factory _KpiMessagesDto.fromJson(Map<String, dynamic> json) =
      _$KpiMessagesDtoImpl.fromJson;

  @override
  String? get error;
  @override
  String? get warning;
  @override
  String? get info;

  /// Create a copy of KpiMessagesDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$KpiMessagesDtoImplCopyWith<_$KpiMessagesDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
