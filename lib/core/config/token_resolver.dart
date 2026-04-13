import 'package:kanbanboard/core/config/build_const.dart';

abstract interface class TokenResolver {
  String resolve();

  bool get isConfigured;
}

final class CompileTimeTokenResolver implements TokenResolver {
  @override
  String resolve() => BuildConst.bearerToken;

  @override
  bool get isConfigured => BuildConst.bearerToken.isNotEmpty;
}
