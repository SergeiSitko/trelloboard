import 'package:flutter/material.dart';

// Модель для тостов
class ToastMessage {
  final String message;
  final ToastType type;
  final Duration duration;
  final String? actionLabel;
  final VoidCallback? onAction;

  const ToastMessage({
    required this.message,
    this.type = ToastType.info,
    this.duration = const Duration(seconds: 3),
    this.actionLabel,
    this.onAction,
  });
}

// Типы тостов
enum ToastType {
  success,
  error,
  warning,
  info,
}

// Модель для SnackBar
class SnackBarData {
  final String message;
  final SnackBarType type;
  final Duration duration;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SnackBarData({
    required this.message,
    this.type = SnackBarType.info,
    this.duration = const Duration(seconds: 4),
    this.actionLabel,
    this.onAction,
  });
}

// Типы SnackBar
enum SnackBarType {
  success,
  error,
  warning,
  info,
}

// Модель для диалогов
class DialogData {
  final String title;
  final String message;
  final List<DialogAction> actions;
  final bool barrierDismissible;
  final Widget? content;

  const DialogData({
    required this.title,
    required this.message,
    this.actions = const [],
    this.barrierDismissible = true,
    this.content,
  });
}

// Действие в диалоге
class DialogAction {
  final String label;
  final VoidCallback? onPressed;
  final bool isDestructive;
  final bool isPrimary;

  const DialogAction({
    required this.label,
    this.onPressed,
    this.isDestructive = false,
    this.isPrimary = false,
  });
}
