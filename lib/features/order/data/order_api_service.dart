import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../global/global_variables.dart';
import '../models/order_model.dart';

class OrderApiService {
  final http.Client _client;

  OrderApiService({http.Client? client}) : _client = client ?? http.Client();

  String get _baseUrl => '$BaseUrl/rest/V1';

  Future<String> createCustomerToken({
    required String email,
    required String password,
  }) async {
    final uri = Uri.parse('$_baseUrl/integration/customer/token');
    final response = await _client.post(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({'username': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      return response.body.replaceAll('"', '').trim();
    }

    try {
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      throw Exception(body['message'] ?? 'Unable to create customer token');
    } catch (_) {
      throw Exception(
        'Unable to create customer token (${response.statusCode})',
      );
    }
  }

  Future<List<OrderModel>> getCustomerOrders({required String token}) async {
    final uri = Uri.parse('$_baseUrl/customer/orders');
    final response = await _client.get(
      uri,
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );

    if (response.statusCode != 200) {
      try {
        final body = jsonDecode(response.body) as Map<String, dynamic>;
        throw Exception(body['message'] ?? 'Unable to fetch customer orders');
      } catch (_) {
        throw Exception(
          'Unable to fetch customer orders (${response.statusCode})',
        );
      }
    }

    final decoded = jsonDecode(response.body);
    final items = _extractItems(decoded);
    return items.map((e) => OrderModel.fromJson(e)).toList();
  }

  Future<List<OrderModel>> getAllOrders({String? token}) async {
    final uri = Uri.parse('$_baseUrl/orders?searchCriteria');
    final headers = <String, String>{'Accept': 'application/json'};
    final authToken = (token ?? public_token).trim();
    if (authToken.isNotEmpty) {
      headers['Authorization'] = 'Bearer $authToken';
    }

    final response = await _client.get(uri, headers: headers);

    if (response.statusCode != 200) {
      try {
        final body = jsonDecode(response.body) as Map<String, dynamic>;
        throw Exception(body['message'] ?? 'Unable to fetch all orders');
      } catch (_) {
        throw Exception('Unable to fetch all orders (${response.statusCode})');
      }
    }

    final decoded = jsonDecode(response.body);
    final items = _extractItems(decoded);
    return items.map((e) => OrderModel.fromJson(e)).toList();
  }

  List<Map<String, dynamic>> _extractItems(dynamic decoded) {
    if (decoded is List) {
      return decoded
          .whereType<Map>()
          .map((e) => e.cast<String, dynamic>())
          .toList();
    }

    if (decoded is Map<String, dynamic>) {
      final rawItems = decoded['items'];
      if (rawItems is List) {
        return rawItems
            .whereType<Map>()
            .map((e) => e.cast<String, dynamic>())
            .toList();
      }
    }

    return const [];
  }
}
