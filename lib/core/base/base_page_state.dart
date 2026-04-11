import 'dart:async';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:kanbanboard/core/base/base_store.dart';
import 'package:kanbanboard/core/base/ui_effect.dart';
import 'package:kanbanboard/core/base/ui_message_models.dart';

/// Базовый класс для всех страниц, которые используют store с UI сообщениями
///
/// Автоматически предоставляет:
/// - StreamBuilder для тостов
/// - StreamBuilder для SnackBar
/// - StreamBuilder для диалогов
/// - Подписку на [BaseStore.uiEffectStream] → [onUiEffect] (после кадра, с проверкой [mounted])
/// - Прямой доступ к store через getter
///
/// Использование:
/// ```dart
/// class MyPage extends StatefulWidget {
///   @override
///   State<MyPage> createState() => _MyPageState();
/// }
///
/// class _MyPageState extends BasePageState<MyPage, MyStore> {
///   @override
///   MyStore createStore() => MyStore();
///
///   @override
///   Widget buildPage(BuildContext context) {
///     return Scaffold(
///       body: Column(
///         children: [
///           Text('Ваш контент'),
///           ElevatedButton(
///             onPressed: () => store.showToastByType('Привет!', ToastType.success),
///             child: Text('Показать тост'),
///           ),
///         ],
///       ),
///     );
///   }
/// }
/// ```
abstract class BasePageState<T extends StatefulWidget, S extends BaseStore> extends State<T> {
  late final S store;
  StreamSubscription<UiEffect>? _uiEffectSubscription;

  @override
  void initState() {
    super.initState();
    store = createStore();
    _uiEffectSubscription = store.uiEffectStream.listen(_queueUiEffect);
  }

  void _queueUiEffect(UiEffect effect) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      await onUiEffect(effect);
    });
  }

  /// Одноразовые эффекты из стора (модалки, навигация). Переопределите в странице; можно `await`.
  Future<void> onUiEffect(UiEffect effect) async {}

  @override
  void dispose() {
    _uiEffectSubscription?.cancel();
    super.dispose();
  }

  /// Переопределите этот метод для создания store
  S createStore();

  /// SnackBar через общий поток UI ([store.snackBarStream]); удобная обёртка над [BaseStore.showSnackBar].
  void showSnackBar({
    required String message,
    SnackBarType type = SnackBarType.info,
    Duration? duration,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    store.showSnackBar(
      message: message,
      type: type,
      duration: duration,
      actionLabel: actionLabel,
      onAction: onAction,
    );
  }

  /// Переопределите этот метод вместо build
  Widget buildPage(BuildContext context);

  @override
  Widget build(BuildContext context) {
    return buildWithUIMessages(context, buildPage(context));
  }

  /// Оборачивает основной контент в UI сообщения
  Widget buildWithUIMessages(BuildContext context, Widget child) {
    return Stack(
      children: [
        child,
        ...buildUIMessages(),
      ],
    );
  }

  /// Строит UI сообщения (диалоги, тосты, SnackBar)
  List<Widget> buildUIMessages() {
    return [
      // Диалоги (поверх всего)
      StreamBuilder<DialogData?>(
        stream: store.dialogStream,
        builder: (context, snapshot) {
          if (snapshot.hasData && snapshot.data != null) {
            return _buildDialog(context, snapshot.data!);
          }
          return const SizedBox.shrink();
        },
      ),

      // Тосты через стандартный API
      StreamBuilder<ToastMessage>(
        stream: store.toastStream,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _showToast(context, snapshot.data!);
            });
          }
          return const SizedBox.shrink();
        },
      ),

      // SnackBar через стандартный API
      StreamBuilder<SnackBarData>(
        stream: store.snackBarStream,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _showSnackBar(context, snapshot.data!);
            });
          }
          return const SizedBox.shrink();
        },
      ),
    ];
  }

  Widget _buildDialog(
    BuildContext context,
    DialogData dialog,
  ) {
    return Container(
      color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.5),
      child: Center(
        child: Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dialog.title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 16),
                if (dialog.content != null)
                  dialog.content!
                else
                  Text(
                    dialog.message,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                if (dialog.actions.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: dialog.actions.map((action) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: TextButton(
                          onPressed: () {
                            // Выполняем действие
                            action.onPressed?.call();
                            // Закрываем диалог
                            store.hideDialog();
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: action.isDestructive
                                ? Theme.of(context).colorScheme.error
                                : action.isPrimary
                                    ? Theme.of(context).colorScheme.primary
                                    : null,
                          ),
                          child: Text(action.label),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showToast(
    BuildContext context,
    ToastMessage toastData,
  ) {
    Fluttertoast.showToast(
      msg: toastData.message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: toastData.duration.inSeconds,
      backgroundColor: _getToastColor(toastData.type),
      textColor: Theme.of(context).colorScheme.onPrimary,
      fontSize: 14,
    );
  }

  void _showSnackBar(
    BuildContext context,
    SnackBarData snackBarData,
  ) {
    final scheme = Theme.of(context).colorScheme;
    // M3: контейнер поверх [surface], чтобы не сливался с фоном экрана (см. surfaceContainer*).
    final backgroundColor = scheme.surfaceContainerHigh;
    final foregroundColor = scheme.onSurface;
    final iconColor = scheme.primary;
    final snackBar = SnackBar(
      behavior: SnackBarBehavior.floating,
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: scheme.outlineVariant.withValues(alpha: 0.35),
        ),
      ),
      content: Row(
        children: [
          Icon(
            _getSnackBarIcon(snackBarData.type),
            color: iconColor,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              snackBarData.message,
              style: TextStyle(
                color: foregroundColor,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
      backgroundColor: backgroundColor,
      duration: snackBarData.duration,
      action: snackBarData.actionLabel != null
          ? SnackBarAction(
              label: snackBarData.actionLabel!,
              textColor: foregroundColor,
              onPressed: () {
                snackBarData.onAction?.call();
              },
            )
          : null,
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  /// Для страниц с вторым [BaseStore]: показать SnackBar из его [BaseStore.snackBarStream] в [StreamBuilder].
  void presentSnackBarData(BuildContext context, SnackBarData data) {
    if (!mounted) return;
    _showSnackBar(context, data);
  }

  Color _getToastColor(ToastType type) {
    switch (type) {
      case ToastType.success:
        return const Color(0xFF66BB6A);
      case ToastType.error:
        return const Color(0xFFF44336);
      case ToastType.warning:
        return const Color(0xFFFF9800);
      case ToastType.info:
        return const Color(0xFF2196F3);
    }
  }

  IconData _getSnackBarIcon(SnackBarType type) {
    switch (type) {
      case SnackBarType.success:
        return Icons.check_circle;
      case SnackBarType.error:
        return Icons.error;
      case SnackBarType.warning:
        return Icons.warning;
      case SnackBarType.info:
        return Icons.info;
    }
  }
}
