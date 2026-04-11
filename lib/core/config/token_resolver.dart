import 'package:kanbanboard/core/config/build_const.dart';

/// Контракт получения Bearer-токена (реализация в DI, без статики в сторе/UI).
abstract interface class TokenResolver {
  String resolve();

  bool get isConfigured;
}

/// Значения из `--dart-define` ([BuildConst]) — прод/локальная сборка.
final class CompileTimeTokenResolver implements TokenResolver {
  @override
  String resolve() => BuildConst.bearerToken;

  @override
  bool get isConfigured => BuildConst.bearerToken.isNotEmpty;
}
