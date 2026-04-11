// ignore_for_file: library_private_types_in_public_api

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import 'package:kanbanboard/core/base/ui_effect.dart';
import 'package:kanbanboard/core/base/ui_message_models.dart';

part 'base_store.g.dart';

abstract class BaseStore = _BaseStore with _$BaseStore;

/// Базовый стор: UI-стримы, [dispose], опционально подписки на доменные события ([registerAppEvents]).
abstract class _BaseStore with Store {
  _BaseStore() {
    scheduleMicrotask(registerAppEvents);
  }

  final List<StreamSubscription<dynamic>> _appEventSubscriptions = [];

  // Состояние загрузки
  @observable
  bool isLoading = false;

  /// Ошибка последней загрузки данных (`null` — без ошибки). Экран может показать плейсхолдер или SnackBar.
  @observable
  String? loadError;

  // UI Stream контроллеры (для локального UI, если понадобится)
  final StreamController<ToastMessage> _toastController =
      StreamController<ToastMessage>.broadcast();
  final StreamController<SnackBarData> _snackBarController =
      StreamController<SnackBarData>.broadcast();
  final StreamController<DialogData?> _dialogController = StreamController<DialogData?>.broadcast();
  final StreamController<UiEffect> _uiEffectController = StreamController<UiEffect>.broadcast();

  // UI Streams
  Stream<ToastMessage> get toastStream => _toastController.stream;

  Stream<SnackBarData> get snackBarStream => _snackBarController.stream;

  Stream<DialogData?> get dialogStream => _dialogController.stream;

  /// Одноразовые эффекты (модалки, навигация из стора и т.д.); подписка в [BasePageState.onUiEffect].
  Stream<UiEffect> get uiEffectStream => _uiEffectController.stream;

  /// Для наследников [BaseStore]: публикация эффекта на [uiEffectStream].
  void emitUiEffect(UiEffect effect) {
    if (!_uiEffectController.isClosed) {
      _uiEffectController.add(effect);
    }
  }

  @action
  void setLoading(bool loading) {
    isLoading = loading;
  }

  // Методы для показа тостов
  void showToast({
    required String message,
    ToastType type = ToastType.info,
    Duration? duration,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final toast = ToastMessage(
      message: message,
      type: type,
      duration: duration ?? const Duration(seconds: 3),
      actionLabel: actionLabel,
      onAction: onAction,
    );

    _toastController.add(toast);
  }

  void showToastByType(
    String message,
    ToastType type, {
    Duration? duration,
  }) {
    showToast(
      message: message,
      type: type,
      duration: duration,
    );
  }

  // Методы для показа SnackBar
  void showSnackBar({
    required String message,
    SnackBarType type = SnackBarType.info,
    Duration? duration,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final snackBar = SnackBarData(
      message: message,
      type: type,
      duration: duration ?? const Duration(seconds: 3),
      actionLabel: actionLabel,
      onAction: onAction,
    );

    _snackBarController.add(snackBar);
  }

  void showSnackBarByType(String message, SnackBarType type, {Duration? duration}) {
    showSnackBar(
      message: message,
      type: type,
      duration: duration,
    );
  }

  // Методы для показа диалогов
  void showDialog({
    required String title,
    required String message,
    Widget? content,
    List<DialogAction> actions = const [],
  }) {
    final dialog = DialogData(
      title: title,
      message: message,
      content: content,
      actions: actions,
    );

    _dialogController.add(dialog);
  }

  void showConfirmDialog({
    required String title,
    required String message,
    required VoidCallback onConfirm,
    String confirmLabel = 'OK',
    String cancelLabel = 'Отмена',
  }) {
    showDialog(
      title: title,
      message: message,
      actions: [
        DialogAction(
          label: cancelLabel,
          onPressed: () {},
        ),
        DialogAction(
          label: confirmLabel,
          onPressed: onConfirm,
          isPrimary: true,
        ),
      ],
    );
  }

  void hideDialog() {
    _dialogController.add(null);
  }

  /// Переопределить в наследнике: подписаться на стримы событий (репозиторий, шина и т.д.).
  /// Вызывается автоматически после создания стора (см. конструктор [_BaseStore]).
  ///
  /// Подписки оформлять через [subscribeToAppEvent] — они отменяются в [dispose].
  void registerAppEvents() {}

  /// Подписка на поток событий; [dispose] отменяет все такие подписки.
  void subscribeToAppEvent<T>(
    Stream<T> stream,
    void Function(T event) onData, {
    Function? onError,
    void Function()? onDone,
    bool cancelOnError = false,
  }) {
    _appEventSubscriptions.add(
      stream.listen(
        onData,
        onError: onError,
        onDone: onDone,
        cancelOnError: cancelOnError,
      ),
    );
  }

  // Очистка ресурсов
  void dispose() {
    for (final s in _appEventSubscriptions) {
      s.cancel();
    }
    _appEventSubscriptions.clear();
    _toastController.close();
    _snackBarController.close();
    _dialogController.close();
    _uiEffectController.close();
  }
}
