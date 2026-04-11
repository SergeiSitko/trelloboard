/// Маркер одноразовых UI-эффектов (аналог «side effects» / SharedFlow без replay).
/// Фичи объявляют sealed-наследников и эмитят через [BaseStore.emitUiEffect].
abstract class UiEffect {}
