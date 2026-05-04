import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api.dart';

class AuthService {

  // COMPANY SIGNUP
  static Future<Map<String, dynamic>> companySignup({
    required String name,
    required String email,
  }) async {

    final url = Uri.parse("$baseUrl/companies/signup/");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "email": email,
      }),
    );

    return jsonDecode(response.body);
  }
}