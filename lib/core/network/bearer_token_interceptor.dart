import 'package:dio/dio.dart';

/// Подставляет `Authorization: Bearer …` на каждый запрос.
class BearerTokenInterceptor extends Interceptor {
  BearerTokenInterceptor({
    required String Function() tokenGetter,
    this.headerName = 'Authorization',
    this.headerPrefix = 'Bearer ',
  }) : _tokenGetter = tokenGetter;

  final String Function() _tokenGetter;
  final String headerName;
  final String headerPrefix;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _tokenGetter();
    if (token.isNotEmpty && !options.headers.containsKey(headerName)) {
      options.headers[headerName] = '$headerPrefix$token';
    }
    handler.next(options);
  }
}
