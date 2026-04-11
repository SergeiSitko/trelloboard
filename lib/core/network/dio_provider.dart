import 'package:dio/dio.dart';

import 'package:kanbanboard/core/config/token_resolver.dart';
import 'package:kanbanboard/core/config/build_const.dart';
import 'package:kanbanboard/core/network/auth_interceptor.dart';
import 'package:kanbanboard/core/network/bearer_token_interceptor.dart';

Dio createDio(TokenResolver tokenResolver) {
  final dio = Dio(
    BaseOptions(
      baseUrl: BuildConst.apiBaseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      validateStatus: (code) => code != null && code < 500,
    ),
  );
  dio.interceptors.addAll([
    AuthInterceptor(tokenResolver: tokenResolver),
    BearerTokenInterceptor(tokenGetter: tokenResolver.resolve),
  ]);
  return dio;
}
