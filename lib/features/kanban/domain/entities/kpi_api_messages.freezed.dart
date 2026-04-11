// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kpi_api_messages.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$KpiApiMessages {
  String? get error => throw _privateConstructorUsedError;
  String? get warning => throw _privateConstructorUsedError;
  String? get info => throw _privateConstructorUsedError;

  /// Create a copy of KpiApiMessages
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $KpiApiMessagesCopyWith<KpiApiMessages> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KpiApiMessagesCopyWith<$Res> {
  factory $KpiApiMessagesCopyWith(
    KpiApiMessages value,
    $Res Function(KpiApiMessages) then,
  ) = _$KpiApiMessagesCopyWithImpl<$Res, KpiApiMessages>;
  @useResult
  $Res call({String? error, String? warning, String? info});
}

/// @nodoc
class _$KpiApiMessagesCopyWithImpl<$Res, $Val extends KpiApiMessages>
    implements $KpiApiMessagesCopyWith<$Res> {
  _$KpiApiMessagesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of KpiApiMessages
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
abstract class _$$KpiApiMessagesImplCopyWith<$Res>
    implements $KpiApiMessagesCopyWith<$Res> {
  factory _$$KpiApiMessagesImplCopyWith(
    _$KpiApiMessagesImpl value,
    $Res Function(_$KpiApiMessagesImpl) then,
  ) = __$$KpiApiMessagesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? error, String? warning, String? info});
}

/// @nodoc
class __$$KpiApiMessagesImplCopyWithImpl<$Res>
    extends _$KpiApiMessagesCopyWithImpl<$Res, _$KpiApiMessagesImpl>
    implements _$$KpiApiMessagesImplCopyWith<$Res> {
  __$$KpiApiMessagesImplCopyWithImpl(
    _$KpiApiMessagesImpl _value,
    $Res Function(_$KpiApiMessagesImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of KpiApiMessages
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? warning = freezed,
    Object? info = freezed,
  }) {
    return _then(
      _$KpiApiMessagesImpl(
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

class _$KpiApiMessagesImpl implements _KpiApiMessages {
  const _$KpiApiMessagesImpl({this.error, this.warning, this.info});

  @override
  final String? error;
  @override
  final String? warning;
  @override
  final String? info;

  @override
  String toString() {
    return 'KpiApiMessages(error: $error, warning: $warning, info: $info)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KpiApiMessagesImpl &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.warning, warning) || other.warning == warning) &&
            (identical(other.info, info) || other.info == info));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error, warning, info);

  /// Create a copy of KpiApiMessages
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$KpiApiMessagesImplCopyWith<_$KpiApiMessagesImpl> get copyWith =>
      __$$KpiApiMessagesImplCopyWithImpl<_$KpiApiMessagesImpl>(
        this,
        _$identity,
      );
}

abstract class _KpiApiMessages implements KpiApiMessages {
  const factory _KpiApiMessages({
    final String? error,
    final String? warning,
    final String? info,
  }) = _$KpiApiMessagesImpl;

  @override
  String? get error;
  @override
  String? get warning;
  @override
  String? get info;

  /// Create a copy of KpiApiMessages
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$KpiApiMessagesImplCopyWith<_$KpiApiMessagesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
