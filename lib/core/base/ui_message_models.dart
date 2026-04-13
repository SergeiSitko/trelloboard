import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ui_message_models.freezed.dart';

@freezed
class ToastMessage with _$ToastMessage {
  const factory ToastMessage({
    required String message,
    @Default(ToastType.info) ToastType type,
    @Default(Duration(seconds: 3)) Duration duration,
    String? actionLabel,
    VoidCallback? onAction,
  }) = _ToastMessage;
}

enum ToastType {
  success,
  error,
  warning,
  info,
}

@freezed
class SnackBarData with _$SnackBarData {
  const factory SnackBarData({
    required String message,
    @Default(SnackBarType.info) SnackBarType type,
    @Default(Duration(seconds: 4)) Duration duration,
    String? actionLabel,
    VoidCallback? onAction,
  }) = _SnackBarData;
}

enum SnackBarType {
  success,
  error,
  warning,
  info,
}

@freezed
class DialogData with _$DialogData {
  const factory DialogData({
    required String title,
    required String message,
    @Default(<DialogAction>[]) List<DialogAction> actions,
    @Default(true) bool barrierDismissible,
    Widget? content,
  }) = _DialogData;
}

@freezed
class DialogAction with _$DialogAction {
  const factory DialogAction({
    required String label,
    VoidCallback? onPressed,
    @Default(false) bool isDestructive,
    @Default(false) bool isPrimary,
  }) = _DialogAction;
}
