/// Compile-time environment (как [BuildConst] в bizz_buddy: `String.fromEnvironment`).
///
/// **Android Studio / VS Code:** Run → Edit Configurations → Additional run args:
/// `--dart-define=BEARER_TOKEN=...`
///
/// **CLI:** `flutter run --dart-define=BEARER_TOKEN=...`
///
/// Один Bearer из задания — передаётся только так (не хардкодить в репозитории).
/// Базовый URL API — в коде ниже.
const _kBearerToken = 'BEARER_TOKEN';

abstract final class BuildConst {
  /// KPI Drive dev API (источник в репозитории, не через dart-define).
  static const String apiBaseUrl = 'https://api.dev.kpi-drive.ru';

  /// Bearer-токен из `--dart-define=BEARER_TOKEN=...` (тот же, что в задании API).
  static const String bearerToken = String.fromEnvironment(
    _kBearerToken,
    defaultValue: '',
  );
}
