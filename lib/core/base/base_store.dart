import 'package:flutter/foundation.dart';

import 'base_state.dart';

/// Хранилище состояния на [ChangeNotifier]: один источник правды + [notifyListeners].
///
/// Наследуйте, задавайте начальное состояние и обновляйте через [setState].
abstract class BaseStore<S extends BaseState> extends ChangeNotifier {
  BaseStore(S initialState) : _state = initialState;

  S _state;

  S get state => _state;

  /// Обновляет состояние и уведомляет слушателей, если значение изменилось.
  @protected
  void setState(S newState) {
    if (_state == newState) {
      return;
    }
    _state = newState;
    notifyListeners();
  }
}
