// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kanban_feed_load_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$KanbanFeedLoadResultEntity {
  List<TaskEntity> get rows => throw _privateConstructorUsedError;

  /// Create a copy of KanbanFeedLoadResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $KanbanFeedLoadResultEntityCopyWith<KanbanFeedLoadResultEntity>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KanbanFeedLoadResultEntityCopyWith<$Res> {
  factory $KanbanFeedLoadResultEntityCopyWith(
    KanbanFeedLoadResultEntity value,
    $Res Function(KanbanFeedLoadResultEntity) then,
  ) =
      _$KanbanFeedLoadResultEntityCopyWithImpl<
        $Res,
        KanbanFeedLoadResultEntity
      >;
  @useResult
  $Res call({List<TaskEntity> rows});
}

/// @nodoc
class _$KanbanFeedLoadResultEntityCopyWithImpl<
  $Res,
  $Val extends KanbanFeedLoadResultEntity
>
    implements $KanbanFeedLoadResultEntityCopyWith<$Res> {
  _$KanbanFeedLoadResultEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of KanbanFeedLoadResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? rows = null}) {
    return _then(
      _value.copyWith(
            rows:
                null == rows
                    ? _value.rows
                    : rows // ignore: cast_nullable_to_non_nullable
                        as List<TaskEntity>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$KanbanFeedLoadResultEntityImplCopyWith<$Res>
    implements $KanbanFeedLoadResultEntityCopyWith<$Res> {
  factory _$$KanbanFeedLoadResultEntityImplCopyWith(
    _$KanbanFeedLoadResultEntityImpl value,
    $Res Function(_$KanbanFeedLoadResultEntityImpl) then,
  ) = __$$KanbanFeedLoadResultEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<TaskEntity> rows});
}

/// @nodoc
class __$$KanbanFeedLoadResultEntityImplCopyWithImpl<$Res>
    extends
        _$KanbanFeedLoadResultEntityCopyWithImpl<
          $Res,
          _$KanbanFeedLoadResultEntityImpl
        >
    implements _$$KanbanFeedLoadResultEntityImplCopyWith<$Res> {
  __$$KanbanFeedLoadResultEntityImplCopyWithImpl(
    _$KanbanFeedLoadResultEntityImpl _value,
    $Res Function(_$KanbanFeedLoadResultEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of KanbanFeedLoadResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? rows = null}) {
    return _then(
      _$KanbanFeedLoadResultEntityImpl(
        rows:
            null == rows
                ? _value._rows
                : rows // ignore: cast_nullable_to_non_nullable
                    as List<TaskEntity>,
      ),
    );
  }
}

/// @nodoc

class _$KanbanFeedLoadResultEntityImpl implements _KanbanFeedLoadResultEntity {
  const _$KanbanFeedLoadResultEntityImpl({required final List<TaskEntity> rows})
    : _rows = rows;

  final List<TaskEntity> _rows;
  @override
  List<TaskEntity> get rows {
    if (_rows is EqualUnmodifiableListView) return _rows;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rows);
  }

  @override
  String toString() {
    return 'KanbanFeedLoadResultEntity(rows: $rows)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KanbanFeedLoadResultEntityImpl &&
            const DeepCollectionEquality().equals(other._rows, _rows));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_rows));

  /// Create a copy of KanbanFeedLoadResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$KanbanFeedLoadResultEntityImplCopyWith<_$KanbanFeedLoadResultEntityImpl>
  get copyWith => __$$KanbanFeedLoadResultEntityImplCopyWithImpl<
    _$KanbanFeedLoadResultEntityImpl
  >(this, _$identity);
}

abstract class _KanbanFeedLoadResultEntity
    implements KanbanFeedLoadResultEntity {
  const factory _KanbanFeedLoadResultEntity({
    required final List<TaskEntity> rows,
  }) = _$KanbanFeedLoadResultEntityImpl;

  @override
  List<TaskEntity> get rows;

  /// Create a copy of KanbanFeedLoadResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$KanbanFeedLoadResultEntityImplCopyWith<_$KanbanFeedLoadResultEntityImpl>
  get copyWith => throw _privateConstructorUsedError;
}
