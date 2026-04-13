// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kanban_board.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$KanbanBoard {
  List<KanbanBoardColumn> get columns => throw _privateConstructorUsedError;

  /// Create a copy of KanbanBoard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $KanbanBoardCopyWith<KanbanBoard> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KanbanBoardCopyWith<$Res> {
  factory $KanbanBoardCopyWith(
    KanbanBoard value,
    $Res Function(KanbanBoard) then,
  ) = _$KanbanBoardCopyWithImpl<$Res, KanbanBoard>;
  @useResult
  $Res call({List<KanbanBoardColumn> columns});
}

/// @nodoc
class _$KanbanBoardCopyWithImpl<$Res, $Val extends KanbanBoard>
    implements $KanbanBoardCopyWith<$Res> {
  _$KanbanBoardCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of KanbanBoard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? columns = null}) {
    return _then(
      _value.copyWith(
            columns:
                null == columns
                    ? _value.columns
                    : columns // ignore: cast_nullable_to_non_nullable
                        as List<KanbanBoardColumn>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$KanbanBoardImplCopyWith<$Res>
    implements $KanbanBoardCopyWith<$Res> {
  factory _$$KanbanBoardImplCopyWith(
    _$KanbanBoardImpl value,
    $Res Function(_$KanbanBoardImpl) then,
  ) = __$$KanbanBoardImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<KanbanBoardColumn> columns});
}

/// @nodoc
class __$$KanbanBoardImplCopyWithImpl<$Res>
    extends _$KanbanBoardCopyWithImpl<$Res, _$KanbanBoardImpl>
    implements _$$KanbanBoardImplCopyWith<$Res> {
  __$$KanbanBoardImplCopyWithImpl(
    _$KanbanBoardImpl _value,
    $Res Function(_$KanbanBoardImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of KanbanBoard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? columns = null}) {
    return _then(
      _$KanbanBoardImpl(
        columns:
            null == columns
                ? _value._columns
                : columns // ignore: cast_nullable_to_non_nullable
                    as List<KanbanBoardColumn>,
      ),
    );
  }
}

/// @nodoc

class _$KanbanBoardImpl implements _KanbanBoard {
  const _$KanbanBoardImpl({required final List<KanbanBoardColumn> columns})
    : _columns = columns;

  final List<KanbanBoardColumn> _columns;
  @override
  List<KanbanBoardColumn> get columns {
    if (_columns is EqualUnmodifiableListView) return _columns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_columns);
  }

  @override
  String toString() {
    return 'KanbanBoard(columns: $columns)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KanbanBoardImpl &&
            const DeepCollectionEquality().equals(other._columns, _columns));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_columns));

  /// Create a copy of KanbanBoard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$KanbanBoardImplCopyWith<_$KanbanBoardImpl> get copyWith =>
      __$$KanbanBoardImplCopyWithImpl<_$KanbanBoardImpl>(this, _$identity);
}

abstract class _KanbanBoard implements KanbanBoard {
  const factory _KanbanBoard({required final List<KanbanBoardColumn> columns}) =
      _$KanbanBoardImpl;

  @override
  List<KanbanBoardColumn> get columns;

  /// Create a copy of KanbanBoard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$KanbanBoardImplCopyWith<_$KanbanBoardImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$KanbanBoardColumn {
  int get parentId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  List<KanbanBoardCard> get cards => throw _privateConstructorUsedError;
  int get folderRowOrder => throw _privateConstructorUsedError;

  /// Create a copy of KanbanBoardColumn
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $KanbanBoardColumnCopyWith<KanbanBoardColumn> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KanbanBoardColumnCopyWith<$Res> {
  factory $KanbanBoardColumnCopyWith(
    KanbanBoardColumn value,
    $Res Function(KanbanBoardColumn) then,
  ) = _$KanbanBoardColumnCopyWithImpl<$Res, KanbanBoardColumn>;
  @useResult
  $Res call({
    int parentId,
    String title,
    List<KanbanBoardCard> cards,
    int folderRowOrder,
  });
}

/// @nodoc
class _$KanbanBoardColumnCopyWithImpl<$Res, $Val extends KanbanBoardColumn>
    implements $KanbanBoardColumnCopyWith<$Res> {
  _$KanbanBoardColumnCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of KanbanBoardColumn
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? parentId = null,
    Object? title = null,
    Object? cards = null,
    Object? folderRowOrder = null,
  }) {
    return _then(
      _value.copyWith(
            parentId:
                null == parentId
                    ? _value.parentId
                    : parentId // ignore: cast_nullable_to_non_nullable
                        as int,
            title:
                null == title
                    ? _value.title
                    : title // ignore: cast_nullable_to_non_nullable
                        as String,
            cards:
                null == cards
                    ? _value.cards
                    : cards // ignore: cast_nullable_to_non_nullable
                        as List<KanbanBoardCard>,
            folderRowOrder:
                null == folderRowOrder
                    ? _value.folderRowOrder
                    : folderRowOrder // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$KanbanBoardColumnImplCopyWith<$Res>
    implements $KanbanBoardColumnCopyWith<$Res> {
  factory _$$KanbanBoardColumnImplCopyWith(
    _$KanbanBoardColumnImpl value,
    $Res Function(_$KanbanBoardColumnImpl) then,
  ) = __$$KanbanBoardColumnImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int parentId,
    String title,
    List<KanbanBoardCard> cards,
    int folderRowOrder,
  });
}

/// @nodoc
class __$$KanbanBoardColumnImplCopyWithImpl<$Res>
    extends _$KanbanBoardColumnCopyWithImpl<$Res, _$KanbanBoardColumnImpl>
    implements _$$KanbanBoardColumnImplCopyWith<$Res> {
  __$$KanbanBoardColumnImplCopyWithImpl(
    _$KanbanBoardColumnImpl _value,
    $Res Function(_$KanbanBoardColumnImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of KanbanBoardColumn
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? parentId = null,
    Object? title = null,
    Object? cards = null,
    Object? folderRowOrder = null,
  }) {
    return _then(
      _$KanbanBoardColumnImpl(
        parentId:
            null == parentId
                ? _value.parentId
                : parentId // ignore: cast_nullable_to_non_nullable
                    as int,
        title:
            null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                    as String,
        cards:
            null == cards
                ? _value._cards
                : cards // ignore: cast_nullable_to_non_nullable
                    as List<KanbanBoardCard>,
        folderRowOrder:
            null == folderRowOrder
                ? _value.folderRowOrder
                : folderRowOrder // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc

class _$KanbanBoardColumnImpl implements _KanbanBoardColumn {
  const _$KanbanBoardColumnImpl({
    required this.parentId,
    required this.title,
    required final List<KanbanBoardCard> cards,
    this.folderRowOrder = 0,
  }) : _cards = cards;

  @override
  final int parentId;
  @override
  final String title;
  final List<KanbanBoardCard> _cards;
  @override
  List<KanbanBoardCard> get cards {
    if (_cards is EqualUnmodifiableListView) return _cards;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cards);
  }

  @override
  @JsonKey()
  final int folderRowOrder;

  @override
  String toString() {
    return 'KanbanBoardColumn(parentId: $parentId, title: $title, cards: $cards, folderRowOrder: $folderRowOrder)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KanbanBoardColumnImpl &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.title, title) || other.title == title) &&
            const DeepCollectionEquality().equals(other._cards, _cards) &&
            (identical(other.folderRowOrder, folderRowOrder) ||
                other.folderRowOrder == folderRowOrder));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    parentId,
    title,
    const DeepCollectionEquality().hash(_cards),
    folderRowOrder,
  );

  /// Create a copy of KanbanBoardColumn
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$KanbanBoardColumnImplCopyWith<_$KanbanBoardColumnImpl> get copyWith =>
      __$$KanbanBoardColumnImplCopyWithImpl<_$KanbanBoardColumnImpl>(
        this,
        _$identity,
      );
}

abstract class _KanbanBoardColumn implements KanbanBoardColumn {
  const factory _KanbanBoardColumn({
    required final int parentId,
    required final String title,
    required final List<KanbanBoardCard> cards,
    final int folderRowOrder,
  }) = _$KanbanBoardColumnImpl;

  @override
  int get parentId;
  @override
  String get title;
  @override
  List<KanbanBoardCard> get cards;
  @override
  int get folderRowOrder;

  /// Create a copy of KanbanBoardColumn
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$KanbanBoardColumnImplCopyWith<_$KanbanBoardColumnImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
