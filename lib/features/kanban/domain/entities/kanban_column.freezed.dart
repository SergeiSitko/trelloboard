// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kanban_column.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$KanbanColumnEntity {
  int get parentId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Create a copy of KanbanColumnEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $KanbanColumnEntityCopyWith<KanbanColumnEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KanbanColumnEntityCopyWith<$Res> {
  factory $KanbanColumnEntityCopyWith(
    KanbanColumnEntity value,
    $Res Function(KanbanColumnEntity) then,
  ) = _$KanbanColumnEntityCopyWithImpl<$Res, KanbanColumnEntity>;
  @useResult
  $Res call({int parentId, String name});
}

/// @nodoc
class _$KanbanColumnEntityCopyWithImpl<$Res, $Val extends KanbanColumnEntity>
    implements $KanbanColumnEntityCopyWith<$Res> {
  _$KanbanColumnEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of KanbanColumnEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? parentId = null, Object? name = null}) {
    return _then(
      _value.copyWith(
            parentId:
                null == parentId
                    ? _value.parentId
                    : parentId // ignore: cast_nullable_to_non_nullable
                        as int,
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$KanbanColumnEntityImplCopyWith<$Res>
    implements $KanbanColumnEntityCopyWith<$Res> {
  factory _$$KanbanColumnEntityImplCopyWith(
    _$KanbanColumnEntityImpl value,
    $Res Function(_$KanbanColumnEntityImpl) then,
  ) = __$$KanbanColumnEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int parentId, String name});
}

/// @nodoc
class __$$KanbanColumnEntityImplCopyWithImpl<$Res>
    extends _$KanbanColumnEntityCopyWithImpl<$Res, _$KanbanColumnEntityImpl>
    implements _$$KanbanColumnEntityImplCopyWith<$Res> {
  __$$KanbanColumnEntityImplCopyWithImpl(
    _$KanbanColumnEntityImpl _value,
    $Res Function(_$KanbanColumnEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of KanbanColumnEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? parentId = null, Object? name = null}) {
    return _then(
      _$KanbanColumnEntityImpl(
        parentId:
            null == parentId
                ? _value.parentId
                : parentId // ignore: cast_nullable_to_non_nullable
                    as int,
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
      ),
    );
  }
}

/// @nodoc

class _$KanbanColumnEntityImpl implements _KanbanColumnEntity {
  const _$KanbanColumnEntityImpl({required this.parentId, required this.name});

  @override
  final int parentId;
  @override
  final String name;

  @override
  String toString() {
    return 'KanbanColumnEntity(parentId: $parentId, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KanbanColumnEntityImpl &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.name, name) || other.name == name));
  }

  @override
  int get hashCode => Object.hash(runtimeType, parentId, name);

  /// Create a copy of KanbanColumnEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$KanbanColumnEntityImplCopyWith<_$KanbanColumnEntityImpl> get copyWith =>
      __$$KanbanColumnEntityImplCopyWithImpl<_$KanbanColumnEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _KanbanColumnEntity implements KanbanColumnEntity {
  const factory _KanbanColumnEntity({
    required final int parentId,
    required final String name,
  }) = _$KanbanColumnEntityImpl;

  @override
  int get parentId;
  @override
  String get name;

  /// Create a copy of KanbanColumnEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$KanbanColumnEntityImplCopyWith<_$KanbanColumnEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
