import 'package:flutter_dotenv/flutter_dotenv.dart';

String _env(String key, {String fallback = ''}) {
  final value = dotenv.env[key]?.trim();
  if (value != null && value.isNotEmpty) {
    return value;
  }
  return fallback;
}

final String BaseUrl = _env('BASE_URL', fallback: 'https://amritbharati.com');
final String public_token = _env('PUBLIC_TOKEN');
final String recaptchaSiteKey = _env('RECAPTCHA_SITE_KEY');
final String recaptchaSecretKey = _env('RECAPTCHA_SECRET_KEY');
