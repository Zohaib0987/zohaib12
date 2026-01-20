import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://10.0.2.2:8080/api";
  static String? token;

  static Future<bool> login(String email, String password) async {
    final url = Uri.parse("$baseUrl/auth/login");
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      token = data["token"];
      return true;
    }
    return false;
  }

  static Future<bool> placeOrder({
    required List<Map<String, String>> cartItems,
    required double total,
  }) async {
    final url = Uri.parse("$baseUrl/orders/create");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "items": cartItems.map((item) {
          return {
            "name": item['name'],
            "price": item['price'],
            "image": item['image'],
          };
        }).toList(),
        "total": total,
      }),
    );

    return response.statusCode == 200 || response.statusCode == 201;
  }
}
