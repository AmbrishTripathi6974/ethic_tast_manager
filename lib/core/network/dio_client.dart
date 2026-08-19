import 'package:dio/dio.dart';

class DioClient {
  DioClient({Dio? dio}) : _dio = dio ?? Dio(_baseOptions);

  static final BaseOptions _baseOptions = BaseOptions(
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 20),
    sendTimeout: const Duration(seconds: 20),
    headers: const {'Accept': 'application/json'},
  );

  final Dio _dio;

  Dio get client {
    if (_dio.interceptors.isEmpty) {
      _dio.interceptors.add(
        InterceptorsWrapper(
          onError: (error, handler) {
            handler.next(error);
          },
        ),
      );
    }
    return _dio;
  }
}
