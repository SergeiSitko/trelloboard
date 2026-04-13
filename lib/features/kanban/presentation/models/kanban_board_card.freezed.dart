// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kanban_board_card.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$KanbanBoardCard {
  int get indicatorToMoId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get parentId => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;

  /// Create a copy of KanbanBoardCard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $KanbanBoardCardCopyWith<KanbanBoardCard> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KanbanBoardCardCopyWith<$Res> {
  factory $KanbanBoardCardCopyWith(
    KanbanBoardCard value,
    $Res Function(KanbanBoardCard) then,
  ) = _$KanbanBoardCardCopyWithImpl<$Res, KanbanBoardCard>;
  @useResult
  $Res call({int indicatorToMoId, String name, int parentId, int order});
}

/// @nodoc
class _$KanbanBoardCardCopyWithImpl<$Res, $Val extends KanbanBoardCard>
    implements $KanbanBoardCardCopyWith<$Res> {
  _$KanbanBoardCardCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of KanbanBoardCard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? indicatorToMoId = null,
    Object? name = null,
    Object? parentId = null,
    Object? order = null,
  }) {
    return _then(
      _value.copyWith(
            indicatorToMoId:
                null == indicatorToMoId
                    ? _value.indicatorToMoId
                    : indicatorToMoId // ignore: cast_nullable_to_non_nullable
                        as int,
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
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
abstract class _$$KanbanBoardCardImplCopyWith<$Res>
    implements $KanbanBoardCardCopyWith<$Res> {
  factory _$$KanbanBoardCardImplCopyWith(
    _$KanbanBoardCardImpl value,
    $Res Function(_$KanbanBoardCardImpl) then,
  ) = __$$KanbanBoardCardImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int indicatorToMoId, String name, int parentId, int order});
}

/// @nodoc
class __$$KanbanBoardCardImplCopyWithImpl<$Res>
    extends _$KanbanBoardCardCopyWithImpl<$Res, _$KanbanBoardCardImpl>
    implements _$$KanbanBoardCardImplCopyWith<$Res> {
  __$$KanbanBoardCardImplCopyWithImpl(
    _$KanbanBoardCardImpl _value,
    $Res Function(_$KanbanBoardCardImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of KanbanBoardCard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? indicatorToMoId = null,
    Object? name = null,
    Object? parentId = null,
    Object? order = null,
  }) {
    return _then(
      _$KanbanBoardCardImpl(
        indicatorToMoId:
            null == indicatorToMoId
                ? _value.indicatorToMoId
                : indicatorToMoId // ignore: cast_nullable_to_non_nullable
                    as int,
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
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

class _$KanbanBoardCardImpl implements _KanbanBoardCard {
  const _$KanbanBoardCardImpl({
    required this.indicatorToMoId,
    required this.name,
    required this.parentId,
    required this.order,
  });

  @override
  final int indicatorToMoId;
  @override
  final String name;
  @override
  final int parentId;
  @override
  final int order;

  @override
  String toString() {
    return 'KanbanBoardCard(indicatorToMoId: $indicatorToMoId, name: $name, parentId: $parentId, order: $order)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KanbanBoardCardImpl &&
            (identical(other.indicatorToMoId, indicatorToMoId) ||
                other.indicatorToMoId == indicatorToMoId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.order, order) || other.order == order));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, indicatorToMoId, name, parentId, order);

  /// Create a copy of KanbanBoardCard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$KanbanBoardCardImplCopyWith<_$KanbanBoardCardImpl> get copyWith =>
      __$$KanbanBoardCardImplCopyWithImpl<_$KanbanBoardCardImpl>(
        this,
        _$identity,
      );
}

abstract class _KanbanBoardCard implements KanbanBoardCard {
  const factory _KanbanBoardCard({
    required final int indicatorToMoId,
    required final String name,
    required final int parentId,
    required final int order,
  }) = _$KanbanBoardCardImpl;

  @override
  int get indicatorToMoId;
  @override
  String get name;
  @override
  int get parentId;
  @override
  int get order;

  /// Create a copy of KanbanBoardCard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$KanbanBoardCardImplCopyWith<_$KanbanBoardCardImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
