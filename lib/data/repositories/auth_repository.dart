import '../models/user_model.dart';
import '../services/auth_api_service.dart';
import '../services/token_storage_service.dart';

class AuthRepository {
  final AuthApiService _apiService;
  final TokenStorageService _tokenStorage;

  AuthRepository({
    AuthApiService? apiService,
    TokenStorageService? tokenStorage,
  }) : _apiService = apiService ?? AuthApiService(),
       _tokenStorage = tokenStorage ?? TokenStorageService();

  /// Login with email and password
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      // Call API
      final authResponse = await _apiService.login(
        email: email,
        password: password,
      );

      // Save token to storage
      await _tokenStorage.saveToken(authResponse.token);

      // Return user model
      final user = UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        firstName: 'User',
        lastName: email.split('@')[0],
        email: email,
        createdAt: DateTime.now(),
      );

      return user;
    } catch (e) {
      final errorMessage = e.toString().replaceAll('Exception: ', '');
      throw Exception(errorMessage);
    }
  }

  /// Register new user with Magento customer API
  Future<UserModel> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String captchaToken,
  }) async {
    try {
      await _apiService.register(
        firstName: firstName,
        lastName: lastName,
        email: email,
        password: password,
        captchaToken: captchaToken,
      );

      return UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        firstName: firstName,
        lastName: lastName,
        email: email,
        createdAt: DateTime.now(),
      );
    } catch (e) {
      final errorMessage = e.toString().replaceAll('Exception: ', '');
      throw Exception(errorMessage);
    }
  }

  /// Get saved token
  Future<String?> getToken() async {
    try {
      final token = await _tokenStorage.getToken();
      return token;
    } catch (e) {
      return null;
    }
  }

  /// Check if user is authenticated
  Future<bool> isAuthenticated() async {
    try {
      return await _tokenStorage.hasToken();
    } catch (e) {
      return false;
    }
  }

  /// Logout user
  Future<void> logout() async {
    try {
      await _tokenStorage.clearToken();
    } catch (e) {
      rethrow;
    }
  }
}
