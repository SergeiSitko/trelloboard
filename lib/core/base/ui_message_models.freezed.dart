// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ui_message_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ToastMessage {
  String get message => throw _privateConstructorUsedError;
  ToastType get type => throw _privateConstructorUsedError;
  Duration get duration => throw _privateConstructorUsedError;
  String? get actionLabel => throw _privateConstructorUsedError;
  VoidCallback? get onAction => throw _privateConstructorUsedError;

  /// Create a copy of ToastMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ToastMessageCopyWith<ToastMessage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ToastMessageCopyWith<$Res> {
  factory $ToastMessageCopyWith(
    ToastMessage value,
    $Res Function(ToastMessage) then,
  ) = _$ToastMessageCopyWithImpl<$Res, ToastMessage>;
  @useResult
  $Res call({
    String message,
    ToastType type,
    Duration duration,
    String? actionLabel,
    VoidCallback? onAction,
  });
}

/// @nodoc
class _$ToastMessageCopyWithImpl<$Res, $Val extends ToastMessage>
    implements $ToastMessageCopyWith<$Res> {
  _$ToastMessageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ToastMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? type = null,
    Object? duration = null,
    Object? actionLabel = freezed,
    Object? onAction = freezed,
  }) {
    return _then(
      _value.copyWith(
            message:
                null == message
                    ? _value.message
                    : message // ignore: cast_nullable_to_non_nullable
                        as String,
            type:
                null == type
                    ? _value.type
                    : type // ignore: cast_nullable_to_non_nullable
                        as ToastType,
            duration:
                null == duration
                    ? _value.duration
                    : duration // ignore: cast_nullable_to_non_nullable
                        as Duration,
            actionLabel:
                freezed == actionLabel
                    ? _value.actionLabel
                    : actionLabel // ignore: cast_nullable_to_non_nullable
                        as String?,
            onAction:
                freezed == onAction
                    ? _value.onAction
                    : onAction // ignore: cast_nullable_to_non_nullable
                        as VoidCallback?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ToastMessageImplCopyWith<$Res>
    implements $ToastMessageCopyWith<$Res> {
  factory _$$ToastMessageImplCopyWith(
    _$ToastMessageImpl value,
    $Res Function(_$ToastMessageImpl) then,
  ) = __$$ToastMessageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String message,
    ToastType type,
    Duration duration,
    String? actionLabel,
    VoidCallback? onAction,
  });
}

/// @nodoc
class __$$ToastMessageImplCopyWithImpl<$Res>
    extends _$ToastMessageCopyWithImpl<$Res, _$ToastMessageImpl>
    implements _$$ToastMessageImplCopyWith<$Res> {
  __$$ToastMessageImplCopyWithImpl(
    _$ToastMessageImpl _value,
    $Res Function(_$ToastMessageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ToastMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? type = null,
    Object? duration = null,
    Object? actionLabel = freezed,
    Object? onAction = freezed,
  }) {
    return _then(
      _$ToastMessageImpl(
        message:
            null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                    as String,
        type:
            null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                    as ToastType,
        duration:
            null == duration
                ? _value.duration
                : duration // ignore: cast_nullable_to_non_nullable
                    as Duration,
        actionLabel:
            freezed == actionLabel
                ? _value.actionLabel
                : actionLabel // ignore: cast_nullable_to_non_nullable
                    as String?,
        onAction:
            freezed == onAction
                ? _value.onAction
                : onAction // ignore: cast_nullable_to_non_nullable
                    as VoidCallback?,
      ),
    );
  }
}

/// @nodoc

class _$ToastMessageImpl implements _ToastMessage {
  const _$ToastMessageImpl({
    required this.message,
    this.type = ToastType.info,
    this.duration = const Duration(seconds: 3),
    this.actionLabel,
    this.onAction,
  });

  @override
  final String message;
  @override
  @JsonKey()
  final ToastType type;
  @override
  @JsonKey()
  final Duration duration;
  @override
  final String? actionLabel;
  @override
  final VoidCallback? onAction;

  @override
  String toString() {
    return 'ToastMessage(message: $message, type: $type, duration: $duration, actionLabel: $actionLabel, onAction: $onAction)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToastMessageImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.actionLabel, actionLabel) ||
                other.actionLabel == actionLabel) &&
            (identical(other.onAction, onAction) ||
                other.onAction == onAction));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, message, type, duration, actionLabel, onAction);

  /// Create a copy of ToastMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ToastMessageImplCopyWith<_$ToastMessageImpl> get copyWith =>
      __$$ToastMessageImplCopyWithImpl<_$ToastMessageImpl>(this, _$identity);
}

abstract class _ToastMessage implements ToastMessage {
  const factory _ToastMessage({
    required final String message,
    final ToastType type,
    final Duration duration,
    final String? actionLabel,
    final VoidCallback? onAction,
  }) = _$ToastMessageImpl;

  @override
  String get message;
  @override
  ToastType get type;
  @override
  Duration get duration;
  @override
  String? get actionLabel;
  @override
  VoidCallback? get onAction;

  /// Create a copy of ToastMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ToastMessageImplCopyWith<_$ToastMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$SnackBarData {
  String get message => throw _privateConstructorUsedError;
  SnackBarType get type => throw _privateConstructorUsedError;
  Duration get duration => throw _privateConstructorUsedError;
  String? get actionLabel => throw _privateConstructorUsedError;
  VoidCallback? get onAction => throw _privateConstructorUsedError;

  /// Create a copy of SnackBarData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SnackBarDataCopyWith<SnackBarData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SnackBarDataCopyWith<$Res> {
  factory $SnackBarDataCopyWith(
    SnackBarData value,
    $Res Function(SnackBarData) then,
  ) = _$SnackBarDataCopyWithImpl<$Res, SnackBarData>;
  @useResult
  $Res call({
    String message,
    SnackBarType type,
    Duration duration,
    String? actionLabel,
    VoidCallback? onAction,
  });
}

/// @nodoc
class _$SnackBarDataCopyWithImpl<$Res, $Val extends SnackBarData>
    implements $SnackBarDataCopyWith<$Res> {
  _$SnackBarDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SnackBarData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? type = null,
    Object? duration = null,
    Object? actionLabel = freezed,
    Object? onAction = freezed,
  }) {
    return _then(
      _value.copyWith(
            message:
                null == message
                    ? _value.message
                    : message // ignore: cast_nullable_to_non_nullable
                        as String,
            type:
                null == type
                    ? _value.type
                    : type // ignore: cast_nullable_to_non_nullable
                        as SnackBarType,
            duration:
                null == duration
                    ? _value.duration
                    : duration // ignore: cast_nullable_to_non_nullable
                        as Duration,
            actionLabel:
                freezed == actionLabel
                    ? _value.actionLabel
                    : actionLabel // ignore: cast_nullable_to_non_nullable
                        as String?,
            onAction:
                freezed == onAction
                    ? _value.onAction
                    : onAction // ignore: cast_nullable_to_non_nullable
                        as VoidCallback?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SnackBarDataImplCopyWith<$Res>
    implements $SnackBarDataCopyWith<$Res> {
  factory _$$SnackBarDataImplCopyWith(
    _$SnackBarDataImpl value,
    $Res Function(_$SnackBarDataImpl) then,
  ) = __$$SnackBarDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String message,
    SnackBarType type,
    Duration duration,
    String? actionLabel,
    VoidCallback? onAction,
  });
}

/// @nodoc
class __$$SnackBarDataImplCopyWithImpl<$Res>
    extends _$SnackBarDataCopyWithImpl<$Res, _$SnackBarDataImpl>
    implements _$$SnackBarDataImplCopyWith<$Res> {
  __$$SnackBarDataImplCopyWithImpl(
    _$SnackBarDataImpl _value,
    $Res Function(_$SnackBarDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SnackBarData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? type = null,
    Object? duration = null,
    Object? actionLabel = freezed,
    Object? onAction = freezed,
  }) {
    return _then(
      _$SnackBarDataImpl(
        message:
            null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                    as String,
        type:
            null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                    as SnackBarType,
        duration:
            null == duration
                ? _value.duration
                : duration // ignore: cast_nullable_to_non_nullable
                    as Duration,
        actionLabel:
            freezed == actionLabel
                ? _value.actionLabel
                : actionLabel // ignore: cast_nullable_to_non_nullable
                    as String?,
        onAction:
            freezed == onAction
                ? _value.onAction
                : onAction // ignore: cast_nullable_to_non_nullable
                    as VoidCallback?,
      ),
    );
  }
}

/// @nodoc

class _$SnackBarDataImpl implements _SnackBarData {
  const _$SnackBarDataImpl({
    required this.message,
    this.type = SnackBarType.info,
    this.duration = const Duration(seconds: 4),
    this.actionLabel,
    this.onAction,
  });

  @override
  final String message;
  @override
  @JsonKey()
  final SnackBarType type;
  @override
  @JsonKey()
  final Duration duration;
  @override
  final String? actionLabel;
  @override
  final VoidCallback? onAction;

  @override
  String toString() {
    return 'SnackBarData(message: $message, type: $type, duration: $duration, actionLabel: $actionLabel, onAction: $onAction)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SnackBarDataImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.actionLabel, actionLabel) ||
                other.actionLabel == actionLabel) &&
            (identical(other.onAction, onAction) ||
                other.onAction == onAction));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, message, type, duration, actionLabel, onAction);

  /// Create a copy of SnackBarData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SnackBarDataImplCopyWith<_$SnackBarDataImpl> get copyWith =>
      __$$SnackBarDataImplCopyWithImpl<_$SnackBarDataImpl>(this, _$identity);
}

abstract class _SnackBarData implements SnackBarData {
  const factory _SnackBarData({
    required final String message,
    final SnackBarType type,
    final Duration duration,
    final String? actionLabel,
    final VoidCallback? onAction,
  }) = _$SnackBarDataImpl;

  @override
  String get message;
  @override
  SnackBarType get type;
  @override
  Duration get duration;
  @override
  String? get actionLabel;
  @override
  VoidCallback? get onAction;

  /// Create a copy of SnackBarData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SnackBarDataImplCopyWith<_$SnackBarDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$DialogData {
  String get title => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<DialogAction> get actions => throw _privateConstructorUsedError;
  bool get barrierDismissible => throw _privateConstructorUsedError;
  Widget? get content => throw _privateConstructorUsedError;

  /// Create a copy of DialogData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DialogDataCopyWith<DialogData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DialogDataCopyWith<$Res> {
  factory $DialogDataCopyWith(
    DialogData value,
    $Res Function(DialogData) then,
  ) = _$DialogDataCopyWithImpl<$Res, DialogData>;
  @useResult
  $Res call({
    String title,
    String message,
    List<DialogAction> actions,
    bool barrierDismissible,
    Widget? content,
  });
}

/// @nodoc
class _$DialogDataCopyWithImpl<$Res, $Val extends DialogData>
    implements $DialogDataCopyWith<$Res> {
  _$DialogDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DialogData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? message = null,
    Object? actions = null,
    Object? barrierDismissible = null,
    Object? content = freezed,
  }) {
    return _then(
      _value.copyWith(
            title:
                null == title
                    ? _value.title
                    : title // ignore: cast_nullable_to_non_nullable
                        as String,
            message:
                null == message
                    ? _value.message
                    : message // ignore: cast_nullable_to_non_nullable
                        as String,
            actions:
                null == actions
                    ? _value.actions
                    : actions // ignore: cast_nullable_to_non_nullable
                        as List<DialogAction>,
            barrierDismissible:
                null == barrierDismissible
                    ? _value.barrierDismissible
                    : barrierDismissible // ignore: cast_nullable_to_non_nullable
                        as bool,
            content:
                freezed == content
                    ? _value.content
                    : content // ignore: cast_nullable_to_non_nullable
                        as Widget?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DialogDataImplCopyWith<$Res>
    implements $DialogDataCopyWith<$Res> {
  factory _$$DialogDataImplCopyWith(
    _$DialogDataImpl value,
    $Res Function(_$DialogDataImpl) then,
  ) = __$$DialogDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String title,
    String message,
    List<DialogAction> actions,
    bool barrierDismissible,
    Widget? content,
  });
}

/// @nodoc
class __$$DialogDataImplCopyWithImpl<$Res>
    extends _$DialogDataCopyWithImpl<$Res, _$DialogDataImpl>
    implements _$$DialogDataImplCopyWith<$Res> {
  __$$DialogDataImplCopyWithImpl(
    _$DialogDataImpl _value,
    $Res Function(_$DialogDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DialogData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? message = null,
    Object? actions = null,
    Object? barrierDismissible = null,
    Object? content = freezed,
  }) {
    return _then(
      _$DialogDataImpl(
        title:
            null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                    as String,
        message:
            null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                    as String,
        actions:
            null == actions
                ? _value._actions
                : actions // ignore: cast_nullable_to_non_nullable
                    as List<DialogAction>,
        barrierDismissible:
            null == barrierDismissible
                ? _value.barrierDismissible
                : barrierDismissible // ignore: cast_nullable_to_non_nullable
                    as bool,
        content:
            freezed == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                    as Widget?,
      ),
    );
  }
}

/// @nodoc

class _$DialogDataImpl implements _DialogData {
  const _$DialogDataImpl({
    required this.title,
    required this.message,
    final List<DialogAction> actions = const <DialogAction>[],
    this.barrierDismissible = true,
    this.content,
  }) : _actions = actions;

  @override
  final String title;
  @override
  final String message;
  final List<DialogAction> _actions;
  @override
  @JsonKey()
  List<DialogAction> get actions {
    if (_actions is EqualUnmodifiableListView) return _actions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_actions);
  }

  @override
  @JsonKey()
  final bool barrierDismissible;
  @override
  final Widget? content;

  @override
  String toString() {
    return 'DialogData(title: $title, message: $message, actions: $actions, barrierDismissible: $barrierDismissible, content: $content)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DialogDataImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._actions, _actions) &&
            (identical(other.barrierDismissible, barrierDismissible) ||
                other.barrierDismissible == barrierDismissible) &&
            (identical(other.content, content) || other.content == content));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    title,
    message,
    const DeepCollectionEquality().hash(_actions),
    barrierDismissible,
    content,
  );

  /// Create a copy of DialogData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DialogDataImplCopyWith<_$DialogDataImpl> get copyWith =>
      __$$DialogDataImplCopyWithImpl<_$DialogDataImpl>(this, _$identity);
}

abstract class _DialogData implements DialogData {
  const factory _DialogData({
    required final String title,
    required final String message,
    final List<DialogAction> actions,
    final bool barrierDismissible,
    final Widget? content,
  }) = _$DialogDataImpl;

  @override
  String get title;
  @override
  String get message;
  @override
  List<DialogAction> get actions;
  @override
  bool get barrierDismissible;
  @override
  Widget? get content;

  /// Create a copy of DialogData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DialogDataImplCopyWith<_$DialogDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$DialogAction {
  String get label => throw _privateConstructorUsedError;
  VoidCallback? get onPressed => throw _privateConstructorUsedError;
  bool get isDestructive => throw _privateConstructorUsedError;
  bool get isPrimary => throw _privateConstructorUsedError;

  /// Create a copy of DialogAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DialogActionCopyWith<DialogAction> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DialogActionCopyWith<$Res> {
  factory $DialogActionCopyWith(
    DialogAction value,
    $Res Function(DialogAction) then,
  ) = _$DialogActionCopyWithImpl<$Res, DialogAction>;
  @useResult
  $Res call({
    String label,
    VoidCallback? onPressed,
    bool isDestructive,
    bool isPrimary,
  });
}

/// @nodoc
class _$DialogActionCopyWithImpl<$Res, $Val extends DialogAction>
    implements $DialogActionCopyWith<$Res> {
  _$DialogActionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DialogAction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? onPressed = freezed,
    Object? isDestructive = null,
    Object? isPrimary = null,
  }) {
    return _then(
      _value.copyWith(
            label:
                null == label
                    ? _value.label
                    : label // ignore: cast_nullable_to_non_nullable
                        as String,
            onPressed:
                freezed == onPressed
                    ? _value.onPressed
                    : onPressed // ignore: cast_nullable_to_non_nullable
                        as VoidCallback?,
            isDestructive:
                null == isDestructive
                    ? _value.isDestructive
                    : isDestructive // ignore: cast_nullable_to_non_nullable
                        as bool,
            isPrimary:
                null == isPrimary
                    ? _value.isPrimary
                    : isPrimary // ignore: cast_nullable_to_non_nullable
                        as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DialogActionImplCopyWith<$Res>
    implements $DialogActionCopyWith<$Res> {
  factory _$$DialogActionImplCopyWith(
    _$DialogActionImpl value,
    $Res Function(_$DialogActionImpl) then,
  ) = __$$DialogActionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String label,
    VoidCallback? onPressed,
    bool isDestructive,
    bool isPrimary,
  });
}

/// @nodoc
class __$$DialogActionImplCopyWithImpl<$Res>
    extends _$DialogActionCopyWithImpl<$Res, _$DialogActionImpl>
    implements _$$DialogActionImplCopyWith<$Res> {
  __$$DialogActionImplCopyWithImpl(
    _$DialogActionImpl _value,
    $Res Function(_$DialogActionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DialogAction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? onPressed = freezed,
    Object? isDestructive = null,
    Object? isPrimary = null,
  }) {
    return _then(
      _$DialogActionImpl(
        label:
            null == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                    as String,
        onPressed:
            freezed == onPressed
                ? _value.onPressed
                : onPressed // ignore: cast_nullable_to_non_nullable
                    as VoidCallback?,
        isDestructive:
            null == isDestructive
                ? _value.isDestructive
                : isDestructive // ignore: cast_nullable_to_non_nullable
                    as bool,
        isPrimary:
            null == isPrimary
                ? _value.isPrimary
                : isPrimary // ignore: cast_nullable_to_non_nullable
                    as bool,
      ),
    );
  }
}

/// @nodoc

class _$DialogActionImpl implements _DialogAction {
  const _$DialogActionImpl({
    required this.label,
    this.onPressed,
    this.isDestructive = false,
    this.isPrimary = false,
  });

  @override
  final String label;
  @override
  final VoidCallback? onPressed;
  @override
  @JsonKey()
  final bool isDestructive;
  @override
  @JsonKey()
  final bool isPrimary;

  @override
  String toString() {
    return 'DialogAction(label: $label, onPressed: $onPressed, isDestructive: $isDestructive, isPrimary: $isPrimary)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DialogActionImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.onPressed, onPressed) ||
                other.onPressed == onPressed) &&
            (identical(other.isDestructive, isDestructive) ||
                other.isDestructive == isDestructive) &&
            (identical(other.isPrimary, isPrimary) ||
                other.isPrimary == isPrimary));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, label, onPressed, isDestructive, isPrimary);

  /// Create a copy of DialogAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DialogActionImplCopyWith<_$DialogActionImpl> get copyWith =>
      __$$DialogActionImplCopyWithImpl<_$DialogActionImpl>(this, _$identity);
}

abstract class _DialogAction implements DialogAction {
  const factory _DialogAction({
    required final String label,
    final VoidCallback? onPressed,
    final bool isDestructive,
    final bool isPrimary,
  }) = _$DialogActionImpl;

  @override
  String get label;
  @override
  VoidCallback? get onPressed;
  @override
  bool get isDestructive;
  @override
  bool get isPrimary;

  /// Create a copy of DialogAction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DialogActionImplCopyWith<_$DialogActionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
