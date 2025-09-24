import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import '../constants/api_constants.dart';

class DioClient {
  final Dio _dio;

  DioClient() : _dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  ) {
    _dio.interceptors.add(
      RetryInterceptor(
        dio: _dio,
        logPrint: (obj) {},
        retries: 3,
        retryDelays: const [
          Duration(milliseconds: 300),
          Duration(milliseconds: 800),
          Duration(milliseconds: 1500),
        ],
      ),
    );
    assert(() {
      _dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: false,
          requestBody: false,
          responseBody: true,
          responseHeader: false,
          compact: true,
          maxWidth: 120,
          error: true,
        ),
      );
      return true;
    }());
  }

  Dio get dio => _dio;
}
