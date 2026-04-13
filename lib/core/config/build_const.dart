const _kBearerToken = 'BEARER_TOKEN';

abstract final class BuildConst {
  static const String apiBaseUrl = 'https://api.dev.kpi-drive.ru';

  static const String bearerToken = String.fromEnvironment(
    _kBearerToken,
    defaultValue: '',
  );
}
