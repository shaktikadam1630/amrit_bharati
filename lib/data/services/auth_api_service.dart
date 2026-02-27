import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../../global/global_variables.dart';
import '../models/auth_response_model.dart';

/// API Service for Authentication
/// Handles all authentication API calls to the Amrit Bharati backend
class AuthApiService {
  static const String _tokenEndpoint = '/integration/customer/token';
  static const String _customersEndpoint = '/customers';

  final http.Client _httpClient;

  AuthApiService({http.Client? httpClient})
    : _httpClient = httpClient ?? http.Client();

  String get _baseUrl => '$BaseUrl/rest/V1';

  Future<void> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String captchaToken,
  }) async {
    try {
      final trimmedCaptchaToken = captchaToken.trim();
      final requestBody = {
        'customer': {
          'email': email,
          'firstname': firstName,
          'lastname': lastName,
        },
        'password': password,
        'captcha_token': trimmedCaptchaToken,
        'g-recaptcha-response': trimmedCaptchaToken,
      };

      final response = await _httpClient
          .post(
            Uri.parse('$_baseUrl$_customersEndpoint'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
              'X-ReCaptcha': trimmedCaptchaToken,
              'X-ReCaptcha-Token': trimmedCaptchaToken,
              'X-Captcha-Token': trimmedCaptchaToken,
            },
            body: jsonEncode(requestBody),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw Exception('Request timeout'),
          );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return;
      }

      debugPrint(
        '[Auth:Register] Failed status=${response.statusCode}, body=${response.body}',
      );

      final errorMessage = _extractMagentoErrorMessage(
        response.statusCode,
        response.body,
      );
      throw Exception(errorMessage);
    } catch (e) {
      if (e is Exception) {
        rethrow;
      }
      throw Exception('Registration error: ${e.toString()}');
    }
  }

  String _extractMagentoErrorMessage(int statusCode, String responseBody) {
    try {
      final errorData = jsonDecode(responseBody) as Map<String, dynamic>;
      final message = (errorData['message'] as String?)?.trim();
      final parameters = errorData['parameters'];
      final errors = errorData['errors'];

      if (message != null && message.isNotEmpty) {
        if (parameters is List && parameters.isNotEmpty) {
          var formatted = message;
          for (final parameter in parameters) {
            formatted = formatted.replaceFirst('%1', parameter.toString());
            formatted = formatted.replaceFirst('%2', parameter.toString());
          }
          return '$formatted (details: ${parameters.join(', ')})';
        }
        return message;
      }

      if (errors != null) {
        return 'Registration failed: $errors';
      }
    } catch (_) {}

    return 'Registration failed with status $statusCode, response: $responseBody';
  }

  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final requestBody = {'username': email, 'password': password};

      final response = await _httpClient
          .post(
            Uri.parse('$_baseUrl$_tokenEndpoint'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode(requestBody),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw Exception('Request timeout'),
          );

      if (response.statusCode == 200) {
        // Token is returned as a plain string
        final token = response.body.replaceAll('"', '').trim();

        return AuthResponseModel(
          token: token,
          success: true,
          message: 'Login successful',
        );
      } else if (response.statusCode == 401) {
        throw Exception('Invalid email or password');
      } else if (response.statusCode == 404) {
        throw Exception('User not found');
      } else {
        try {
          final errorData = jsonDecode(response.body) as Map<String, dynamic>;
          final errorMessage = errorData['message'] ?? 'Login failed';
          throw Exception(errorMessage);
        } catch (e) {
          throw Exception('Login failed with status ${response.statusCode}');
        }
      }
    } catch (e) {
      throw Exception('Login error: ${e.toString()}');
    }
  }
}
