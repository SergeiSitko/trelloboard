// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mo_indicators_data_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MoIndicatorsDataDto _$MoIndicatorsDataDtoFromJson(Map<String, dynamic> json) {
  return _MoIndicatorsDataDto.fromJson(json);
}

/// @nodoc
mixin _$MoIndicatorsDataDto {
  int? get page => throw _privateConstructorUsedError;
  @JsonKey(name: 'pages_count')
  int? get pagesCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'rows_count')
  int? get rowsCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'rows_total_count')
  int? get rowsTotalCount => throw _privateConstructorUsedError;
  List<IndicatorRowDto> get rows => throw _privateConstructorUsedError;

  /// Serializes this MoIndicatorsDataDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MoIndicatorsDataDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MoIndicatorsDataDtoCopyWith<MoIndicatorsDataDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MoIndicatorsDataDtoCopyWith<$Res> {
  factory $MoIndicatorsDataDtoCopyWith(
    MoIndicatorsDataDto value,
    $Res Function(MoIndicatorsDataDto) then,
  ) = _$MoIndicatorsDataDtoCopyWithImpl<$Res, MoIndicatorsDataDto>;
  @useResult
  $Res call({
    int? page,
    @JsonKey(name: 'pages_count') int? pagesCount,
    @JsonKey(name: 'rows_count') int? rowsCount,
    @JsonKey(name: 'rows_total_count') int? rowsTotalCount,
    List<IndicatorRowDto> rows,
  });
}

/// @nodoc
class _$MoIndicatorsDataDtoCopyWithImpl<$Res, $Val extends MoIndicatorsDataDto>
    implements $MoIndicatorsDataDtoCopyWith<$Res> {
  _$MoIndicatorsDataDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MoIndicatorsDataDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = freezed,
    Object? pagesCount = freezed,
    Object? rowsCount = freezed,
    Object? rowsTotalCount = freezed,
    Object? rows = null,
  }) {
    return _then(
      _value.copyWith(
            page:
                freezed == page
                    ? _value.page
                    : page // ignore: cast_nullable_to_non_nullable
                        as int?,
            pagesCount:
                freezed == pagesCount
                    ? _value.pagesCount
                    : pagesCount // ignore: cast_nullable_to_non_nullable
                        as int?,
            rowsCount:
                freezed == rowsCount
                    ? _value.rowsCount
                    : rowsCount // ignore: cast_nullable_to_non_nullable
                        as int?,
            rowsTotalCount:
                freezed == rowsTotalCount
                    ? _value.rowsTotalCount
                    : rowsTotalCount // ignore: cast_nullable_to_non_nullable
                        as int?,
            rows:
                null == rows
                    ? _value.rows
                    : rows // ignore: cast_nullable_to_non_nullable
                        as List<IndicatorRowDto>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MoIndicatorsDataDtoImplCopyWith<$Res>
    implements $MoIndicatorsDataDtoCopyWith<$Res> {
  factory _$$MoIndicatorsDataDtoImplCopyWith(
    _$MoIndicatorsDataDtoImpl value,
    $Res Function(_$MoIndicatorsDataDtoImpl) then,
  ) = __$$MoIndicatorsDataDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? page,
    @JsonKey(name: 'pages_count') int? pagesCount,
    @JsonKey(name: 'rows_count') int? rowsCount,
    @JsonKey(name: 'rows_total_count') int? rowsTotalCount,
    List<IndicatorRowDto> rows,
  });
}

/// @nodoc
class __$$MoIndicatorsDataDtoImplCopyWithImpl<$Res>
    extends _$MoIndicatorsDataDtoCopyWithImpl<$Res, _$MoIndicatorsDataDtoImpl>
    implements _$$MoIndicatorsDataDtoImplCopyWith<$Res> {
  __$$MoIndicatorsDataDtoImplCopyWithImpl(
    _$MoIndicatorsDataDtoImpl _value,
    $Res Function(_$MoIndicatorsDataDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MoIndicatorsDataDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = freezed,
    Object? pagesCount = freezed,
    Object? rowsCount = freezed,
    Object? rowsTotalCount = freezed,
    Object? rows = null,
  }) {
    return _then(
      _$MoIndicatorsDataDtoImpl(
        page:
            freezed == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                    as int?,
        pagesCount:
            freezed == pagesCount
                ? _value.pagesCount
                : pagesCount // ignore: cast_nullable_to_non_nullable
                    as int?,
        rowsCount:
            freezed == rowsCount
                ? _value.rowsCount
                : rowsCount // ignore: cast_nullable_to_non_nullable
                    as int?,
        rowsTotalCount:
            freezed == rowsTotalCount
                ? _value.rowsTotalCount
                : rowsTotalCount // ignore: cast_nullable_to_non_nullable
                    as int?,
        rows:
            null == rows
                ? _value._rows
                : rows // ignore: cast_nullable_to_non_nullable
                    as List<IndicatorRowDto>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MoIndicatorsDataDtoImpl implements _MoIndicatorsDataDto {
  const _$MoIndicatorsDataDtoImpl({
    this.page,
    @JsonKey(name: 'pages_count') this.pagesCount,
    @JsonKey(name: 'rows_count') this.rowsCount,
    @JsonKey(name: 'rows_total_count') this.rowsTotalCount,
    required final List<IndicatorRowDto> rows,
  }) : _rows = rows;

  factory _$MoIndicatorsDataDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$MoIndicatorsDataDtoImplFromJson(json);

  @override
  final int? page;
  @override
  @JsonKey(name: 'pages_count')
  final int? pagesCount;
  @override
  @JsonKey(name: 'rows_count')
  final int? rowsCount;
  @override
  @JsonKey(name: 'rows_total_count')
  final int? rowsTotalCount;
  final List<IndicatorRowDto> _rows;
  @override
  List<IndicatorRowDto> get rows {
    if (_rows is EqualUnmodifiableListView) return _rows;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rows);
  }

  @override
  String toString() {
    return 'MoIndicatorsDataDto(page: $page, pagesCount: $pagesCount, rowsCount: $rowsCount, rowsTotalCount: $rowsTotalCount, rows: $rows)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MoIndicatorsDataDtoImpl &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pagesCount, pagesCount) ||
                other.pagesCount == pagesCount) &&
            (identical(other.rowsCount, rowsCount) ||
                other.rowsCount == rowsCount) &&
            (identical(other.rowsTotalCount, rowsTotalCount) ||
                other.rowsTotalCount == rowsTotalCount) &&
            const DeepCollectionEquality().equals(other._rows, _rows));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    page,
    pagesCount,
    rowsCount,
    rowsTotalCount,
    const DeepCollectionEquality().hash(_rows),
  );

  /// Create a copy of MoIndicatorsDataDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MoIndicatorsDataDtoImplCopyWith<_$MoIndicatorsDataDtoImpl> get copyWith =>
      __$$MoIndicatorsDataDtoImplCopyWithImpl<_$MoIndicatorsDataDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MoIndicatorsDataDtoImplToJson(this);
  }
}

abstract class _MoIndicatorsDataDto implements MoIndicatorsDataDto {
  const factory _MoIndicatorsDataDto({
    final int? page,
    @JsonKey(name: 'pages_count') final int? pagesCount,
    @JsonKey(name: 'rows_count') final int? rowsCount,
    @JsonKey(name: 'rows_total_count') final int? rowsTotalCount,
    required final List<IndicatorRowDto> rows,
  }) = _$MoIndicatorsDataDtoImpl;

  factory _MoIndicatorsDataDto.fromJson(Map<String, dynamic> json) =
      _$MoIndicatorsDataDtoImpl.fromJson;

  @override
  int? get page;
  @override
  @JsonKey(name: 'pages_count')
  int? get pagesCount;
  @override
  @JsonKey(name: 'rows_count')
  int? get rowsCount;
  @override
  @JsonKey(name: 'rows_total_count')
  int? get rowsTotalCount;
  @override
  List<IndicatorRowDto> get rows;

  /// Create a copy of MoIndicatorsDataDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MoIndicatorsDataDtoImplCopyWith<_$MoIndicatorsDataDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
