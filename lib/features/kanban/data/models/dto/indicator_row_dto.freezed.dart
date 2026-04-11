// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'indicator_row_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

IndicatorRowDto _$IndicatorRowDtoFromJson(Map<String, dynamic> json) {
  return _IndicatorRowDto.fromJson(json);
}

/// @nodoc
mixin _$IndicatorRowDto {
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'indicator_to_mo_id')
  int get indicatorToMoId => throw _privateConstructorUsedError;
  @JsonKey(name: 'parent_id')
  int get parentId => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;

  /// Serializes this IndicatorRowDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of IndicatorRowDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IndicatorRowDtoCopyWith<IndicatorRowDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndicatorRowDtoCopyWith<$Res> {
  factory $IndicatorRowDtoCopyWith(
    IndicatorRowDto value,
    $Res Function(IndicatorRowDto) then,
  ) = _$IndicatorRowDtoCopyWithImpl<$Res, IndicatorRowDto>;
  @useResult
  $Res call({
    String name,
    @JsonKey(name: 'indicator_to_mo_id') int indicatorToMoId,
    @JsonKey(name: 'parent_id') int parentId,
    int order,
  });
}

/// @nodoc
class _$IndicatorRowDtoCopyWithImpl<$Res, $Val extends IndicatorRowDto>
    implements $IndicatorRowDtoCopyWith<$Res> {
  _$IndicatorRowDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of IndicatorRowDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? indicatorToMoId = null,
    Object? parentId = null,
    Object? order = null,
  }) {
    return _then(
      _value.copyWith(
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
            indicatorToMoId:
                null == indicatorToMoId
                    ? _value.indicatorToMoId
                    : indicatorToMoId // ignore: cast_nullable_to_non_nullable
                        as int,
            parentId:
                null == parentId
                    ? _value.parentId
                    : parentId // ignore: cast_nullable_to_non_nullable
                        as int,
            order:
                null == order
                    ? _value.order
                    : order // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$IndicatorRowDtoImplCopyWith<$Res>
    implements $IndicatorRowDtoCopyWith<$Res> {
  factory _$$IndicatorRowDtoImplCopyWith(
    _$IndicatorRowDtoImpl value,
    $Res Function(_$IndicatorRowDtoImpl) then,
  ) = __$$IndicatorRowDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    @JsonKey(name: 'indicator_to_mo_id') int indicatorToMoId,
    @JsonKey(name: 'parent_id') int parentId,
    int order,
  });
}

/// @nodoc
class __$$IndicatorRowDtoImplCopyWithImpl<$Res>
    extends _$IndicatorRowDtoCopyWithImpl<$Res, _$IndicatorRowDtoImpl>
    implements _$$IndicatorRowDtoImplCopyWith<$Res> {
  __$$IndicatorRowDtoImplCopyWithImpl(
    _$IndicatorRowDtoImpl _value,
    $Res Function(_$IndicatorRowDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of IndicatorRowDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? indicatorToMoId = null,
    Object? parentId = null,
    Object? order = null,
  }) {
    return _then(
      _$IndicatorRowDtoImpl(
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
        indicatorToMoId:
            null == indicatorToMoId
                ? _value.indicatorToMoId
                : indicatorToMoId // ignore: cast_nullable_to_non_nullable
                    as int,
        parentId:
            null == parentId
                ? _value.parentId
                : parentId // ignore: cast_nullable_to_non_nullable
                    as int,
        order:
            null == order
                ? _value.order
                : order // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$IndicatorRowDtoImpl implements _IndicatorRowDto {
  const _$IndicatorRowDtoImpl({
    required this.name,
    @JsonKey(name: 'indicator_to_mo_id') required this.indicatorToMoId,
    @JsonKey(name: 'parent_id') required this.parentId,
    required this.order,
  });

  factory _$IndicatorRowDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$IndicatorRowDtoImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(name: 'indicator_to_mo_id')
  final int indicatorToMoId;
  @override
  @JsonKey(name: 'parent_id')
  final int parentId;
  @override
  final int order;

  @override
  String toString() {
    return 'IndicatorRowDto(name: $name, indicatorToMoId: $indicatorToMoId, parentId: $parentId, order: $order)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndicatorRowDtoImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.indicatorToMoId, indicatorToMoId) ||
                other.indicatorToMoId == indicatorToMoId) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.order, order) || other.order == order));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, indicatorToMoId, parentId, order);

  /// Create a copy of IndicatorRowDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IndicatorRowDtoImplCopyWith<_$IndicatorRowDtoImpl> get copyWith =>
      __$$IndicatorRowDtoImplCopyWithImpl<_$IndicatorRowDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$IndicatorRowDtoImplToJson(this);
  }
}

abstract class _IndicatorRowDto implements IndicatorRowDto {
  const factory _IndicatorRowDto({
    required final String name,
    @JsonKey(name: 'indicator_to_mo_id') required final int indicatorToMoId,
    @JsonKey(name: 'parent_id') required final int parentId,
    required final int order,
  }) = _$IndicatorRowDtoImpl;

  factory _IndicatorRowDto.fromJson(Map<String, dynamic> json) =
      _$IndicatorRowDtoImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(name: 'indicator_to_mo_id')
  int get indicatorToMoId;
  @override
  @JsonKey(name: 'parent_id')
  int get parentId;
  @override
  int get order;

  /// Create a copy of IndicatorRowDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IndicatorRowDtoImplCopyWith<_$IndicatorRowDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
