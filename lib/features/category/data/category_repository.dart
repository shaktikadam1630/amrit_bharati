import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../../data/services/token_storage_service.dart';
import '../../../global/global_variables.dart';
import '../models/category_model.dart';

class CategoryRepository {
  String baseUrl = BaseUrl;
  Future<List<Category>> fetchCategories() async {
    final uri = Uri.parse('$baseUrl/rest/V1/categories');

    final headers = <String, String>{
      if (public_token.isNotEmpty) 'Authorization': 'Bearer $public_token',
      'Accept': 'application/json',
    };

    final resp = await http
        .get(uri, headers: headers)
        .timeout(const Duration(seconds: 10));
    if (resp.statusCode != 200) {
      // include body to help debugging (may contain error details)
      throw Exception(
        'Failed to load categories (${resp.statusCode}): ${resp.body}',
      );
    }
    final Map<String, dynamic> json =
        jsonDecode(resp.body) as Map<String, dynamic>;
    // API returns root category with children_data
    final children = (json['children_data'] as List<dynamic>?) ?? [];
    return children
        .map((e) => Category.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
