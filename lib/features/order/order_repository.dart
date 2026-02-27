import '../../data/services/token_storage_service.dart';
import 'data/order_api_service.dart';
import 'models/order_model.dart';

class OrderRepository {
  final OrderApiService _apiService;
  final TokenStorageService _tokenStorage;

  OrderRepository({
    OrderApiService? apiService,
    TokenStorageService? tokenStorage,
  }) : _apiService = apiService ?? OrderApiService(),
       _tokenStorage = tokenStorage ?? TokenStorageService();

  Future<bool> hasCustomerToken() {
    return _tokenStorage.hasToken();
  }

  Future<List<OrderModel>> fetchCustomerOrders({
    String? email,
    String? password,
  }) async {
    var token = await _tokenStorage.getToken();

    final hasCredentials =
        email != null &&
        email.isNotEmpty &&
        password != null &&
        password.isNotEmpty;

    if ((token == null || token.isEmpty) && hasCredentials) {
      token = await _apiService.createCustomerToken(
        email: email,
        password: password,
      );
      await _tokenStorage.saveToken(token);
    }

    if (token == null || token.isEmpty) {
      throw Exception(
        'Login required. Please login first or provide customer email and password.',
      );
    }

    return _apiService.getCustomerOrders(token: token);
  }

  Future<List<OrderModel>> fetchAllOrders({String? token}) {
    return _apiService.getAllOrders(token: token);
  }

  Future<OrderModel> trackOrder({
    required String orderNumber,
    String? email,
    String? password,
  }) async {
    final orders = await fetchCustomerOrders(email: email, password: password);
    final normalized = orderNumber.trim().toLowerCase();

    for (final order in orders) {
      if (order.incrementId.trim().toLowerCase() == normalized ||
          order.id.trim().toLowerCase() == normalized) {
        return order;
      }
    }

    throw Exception('Order not found for number $orderNumber');
  }
}
