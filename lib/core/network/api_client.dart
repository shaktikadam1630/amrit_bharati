import 'package:dio/dio.dart';

class ApiClient {
  static const String baseUrl = 'https://yourdomain.com/api/';
  static const Duration timeoutDuration = Duration(seconds: 30);

  late final Dio _dio;

  ApiClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: timeoutDuration,
        receiveTimeout: timeoutDuration,
        contentType: Headers.jsonContentType,
      ),
    );

    // Add interceptors if needed (logging, auth tokens, etc.)
    _dio.interceptors.add(
      LogInterceptor(requestBody: true, responseBody: true),
    );
  }

  /// Register a new user via the /register endpoint
  ///
  /// Throws [DioException] if the request fails
  Future<Map<String, dynamic>> register({
    required String firstname,
    required String lastname,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        'register',
        data: {
          'firstname': firstname,
          'lastname': lastname,
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data as Map<String, dynamic>;
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          message: 'Failed to register user',
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: 'register'),
        error: e,
        type: DioExceptionType.unknown,
        message: 'Unexpected error: $e',
      );
    }
  }
}
