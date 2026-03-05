import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';
import '../models/user.dart';

class ApiService {
  static const String _baseUrl = 'https://fakestoreapi.com';

  /// POST /auth/login — returns JWT token string on success, throws on failure.
  static Future<String> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username,
        'password': password,
      }),
    );

    // Debug: print full response
    print('Login response [${response.statusCode}]: ${response.body}');

    final data = jsonDecode(response.body);

    // The API returns a token on success
    if (data is Map && data.containsKey('token') && data['token'] != null) {
      return data['token'];
    } else {
      throw Exception(data['msg'] ?? 'Login failed: ${response.statusCode}');
    }
  }

  /// GET /products — returns list of all products.
  static Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse('$_baseUrl/products'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load products: ${response.statusCode}');
    }
  }

  /// GET /users — returns list of all users.
  static Future<List<User>> fetchUsers() async {
    final response = await http.get(Uri.parse('$_baseUrl/users'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => User.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load users: ${response.statusCode}');
    }
  }
}
