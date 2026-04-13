// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kanban_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$KanbanPageEntity {
  KpiApiMessagesEntity get apiMessages => throw _privateConstructorUsedError;
  List<TaskEntity> get rows => throw _privateConstructorUsedError;
  int? get page => throw _privateConstructorUsedError;
  int? get pagesCount => throw _privateConstructorUsedError;
  int? get rowsCount => throw _privateConstructorUsedError;
  int? get rowsTotalCount => throw _privateConstructorUsedError;

  /// Create a copy of KanbanPageEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $KanbanPageEntityCopyWith<KanbanPageEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KanbanPageEntityCopyWith<$Res> {
  factory $KanbanPageEntityCopyWith(
    KanbanPageEntity value,
    $Res Function(KanbanPageEntity) then,
  ) = _$KanbanPageEntityCopyWithImpl<$Res, KanbanPageEntity>;
  @useResult
  $Res call({
    KpiApiMessagesEntity apiMessages,
    List<TaskEntity> rows,
    int? page,
    int? pagesCount,
    int? rowsCount,
    int? rowsTotalCount,
  });

  $KpiApiMessagesEntityCopyWith<$Res> get apiMessages;
}

/// @nodoc
class _$KanbanPageEntityCopyWithImpl<$Res, $Val extends KanbanPageEntity>
    implements $KanbanPageEntityCopyWith<$Res> {
  _$KanbanPageEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of KanbanPageEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? apiMessages = null,
    Object? rows = null,
    Object? page = freezed,
    Object? pagesCount = freezed,
    Object? rowsCount = freezed,
    Object? rowsTotalCount = freezed,
  }) {
    return _then(
      _value.copyWith(
            apiMessages:
                null == apiMessages
                    ? _value.apiMessages
                    : apiMessages // ignore: cast_nullable_to_non_nullable
                        as KpiApiMessagesEntity,
            rows:
                null == rows
                    ? _value.rows
                    : rows // ignore: cast_nullable_to_non_nullable
                        as List<TaskEntity>,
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
          )
          as $Val,
    );
  }

  /// Create a copy of KanbanPageEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $KpiApiMessagesEntityCopyWith<$Res> get apiMessages {
    return $KpiApiMessagesEntityCopyWith<$Res>(_value.apiMessages, (value) {
      return _then(_value.copyWith(apiMessages: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$KanbanPageEntityImplCopyWith<$Res>
    implements $KanbanPageEntityCopyWith<$Res> {
  factory _$$KanbanPageEntityImplCopyWith(
    _$KanbanPageEntityImpl value,
    $Res Function(_$KanbanPageEntityImpl) then,
  ) = __$$KanbanPageEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    KpiApiMessagesEntity apiMessages,
    List<TaskEntity> rows,
    int? page,
    int? pagesCount,
    int? rowsCount,
    int? rowsTotalCount,
  });

  @override
  $KpiApiMessagesEntityCopyWith<$Res> get apiMessages;
}

/// @nodoc
class __$$KanbanPageEntityImplCopyWithImpl<$Res>
    extends _$KanbanPageEntityCopyWithImpl<$Res, _$KanbanPageEntityImpl>
    implements _$$KanbanPageEntityImplCopyWith<$Res> {
  __$$KanbanPageEntityImplCopyWithImpl(
    _$KanbanPageEntityImpl _value,
    $Res Function(_$KanbanPageEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of KanbanPageEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? apiMessages = null,
    Object? rows = null,
    Object? page = freezed,
    Object? pagesCount = freezed,
    Object? rowsCount = freezed,
    Object? rowsTotalCount = freezed,
  }) {
    return _then(
      _$KanbanPageEntityImpl(
        apiMessages:
            null == apiMessages
                ? _value.apiMessages
                : apiMessages // ignore: cast_nullable_to_non_nullable
                    as KpiApiMessagesEntity,
        rows:
            null == rows
                ? _value._rows
                : rows // ignore: cast_nullable_to_non_nullable
                    as List<TaskEntity>,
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
      ),
    );
  }
}

/// @nodoc

class _$KanbanPageEntityImpl implements _KanbanPageEntity {
  const _$KanbanPageEntityImpl({
    required this.apiMessages,
    required final List<TaskEntity> rows,
    this.page,
    this.pagesCount,
    this.rowsCount,
    this.rowsTotalCount,
  }) : _rows = rows;

  @override
  final KpiApiMessagesEntity apiMessages;
  final List<TaskEntity> _rows;
  @override
  List<TaskEntity> get rows {
    if (_rows is EqualUnmodifiableListView) return _rows;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rows);
  }

  @override
  final int? page;
  @override
  final int? pagesCount;
  @override
  final int? rowsCount;
  @override
  final int? rowsTotalCount;

  @override
  String toString() {
    return 'KanbanPageEntity(apiMessages: $apiMessages, rows: $rows, page: $page, pagesCount: $pagesCount, rowsCount: $rowsCount, rowsTotalCount: $rowsTotalCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KanbanPageEntityImpl &&
            (identical(other.apiMessages, apiMessages) ||
                other.apiMessages == apiMessages) &&
            const DeepCollectionEquality().equals(other._rows, _rows) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pagesCount, pagesCount) ||
                other.pagesCount == pagesCount) &&
            (identical(other.rowsCount, rowsCount) ||
                other.rowsCount == rowsCount) &&
            (identical(other.rowsTotalCount, rowsTotalCount) ||
                other.rowsTotalCount == rowsTotalCount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    apiMessages,
    const DeepCollectionEquality().hash(_rows),
    page,
    pagesCount,
    rowsCount,
    rowsTotalCount,
  );

  /// Create a copy of KanbanPageEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$KanbanPageEntityImplCopyWith<_$KanbanPageEntityImpl> get copyWith =>
      __$$KanbanPageEntityImplCopyWithImpl<_$KanbanPageEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _KanbanPageEntity implements KanbanPageEntity {
  const factory _KanbanPageEntity({
    required final KpiApiMessagesEntity apiMessages,
    required final List<TaskEntity> rows,
    final int? page,
    final int? pagesCount,
    final int? rowsCount,
    final int? rowsTotalCount,
  }) = _$KanbanPageEntityImpl;

  @override
  KpiApiMessagesEntity get apiMessages;
  @override
  List<TaskEntity> get rows;
  @override
  int? get page;
  @override
  int? get pagesCount;
  @override
  int? get rowsCount;
  @override
  int? get rowsTotalCount;

  /// Create a copy of KanbanPageEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$KanbanPageEntityImplCopyWith<_$KanbanPageEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
