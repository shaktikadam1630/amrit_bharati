import 'dart:convert';
import 'package:AmritBharati/global/global_variables.dart';
import 'package:http/http.dart' as http;
import 'models/product_model.dart';


class ProductRepository {
  

  Future<List<ProductModel>> fetchProducts({
    String? categoryId,
    int pageSize = 24,
    int currentPage = 1,
    String? searchQuery,
  }) async {
    final token =public_token;
    final headers = <String, String>{'Content-Type': 'application/json'};
    if (token.isNotEmpty) headers['Authorization'] = 'Bearer $token';

    final params = <String, String>{
      'searchCriteria[pageSize]': '$pageSize',
      'searchCriteria[currentPage]': '$currentPage',
    };

    if (categoryId != null && categoryId.isNotEmpty) {
      params['searchCriteria[filter_groups][0][filters][0][field]'] =
          'category_id';
      params['searchCriteria[filter_groups][0][filters][0][value]'] =
          categoryId;
      params['searchCriteria[filter_groups][0][filters][0][condition_type]'] =
          'eq';
    }

    if (searchQuery != null && searchQuery.isNotEmpty) {
      params['searchCriteria[filter_groups][1][filters][0][field]'] = 'name';
      params['searchCriteria[filter_groups][1][filters][0][value]'] =
          '%$searchQuery%';
      params['searchCriteria[filter_groups][1][filters][0][condition_type]'] =
          'like';
    }

    final uri = Uri.parse(
      '$BaseUrl/rest/V1/products',
    ).replace(queryParameters: params);
    final resp = await http.get(uri, headers: headers);
    if (resp.statusCode == 200) {
      final jsonBody = jsonDecode(resp.body) as Map<String, dynamic>;
      final items = jsonBody['items'] as List<dynamic>? ?? [];
      return items
          .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load products: ${resp.statusCode}');
    }
  }
}
