/// Базовый класс для неизменяемого состояния экрана или фичи.
///
/// Для корректного сравнения при [BaseStore.setState] переопределяйте
/// [==] и [hashCode], если в состоянии есть поля (или используйте пакеты
/// вроде `equatable` / codegen).
abstract class BaseState {
  const BaseState();
}
