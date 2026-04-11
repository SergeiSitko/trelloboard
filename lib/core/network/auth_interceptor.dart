import 'package:dio/dio.dart';

import 'package:kanbanboard/core/config/token_resolver.dart';
import 'package:kanbanboard/core/network/missing_token_exception.dart';

/// Перед любым запросом: без токена в сборке — [handler.reject], сеть не трогаем.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({required TokenResolver tokenResolver}) : _tokenResolver = tokenResolver;

  final TokenResolver _tokenResolver;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (_tokenResolver.isConfigured) {
      handler.next(options);
    } else {
      handler.reject(
        DioException(
          requestOptions: options,
          error: const MissingTokenException(),
          type: DioExceptionType.cancel,
        ),
      );
    }
  }
}
