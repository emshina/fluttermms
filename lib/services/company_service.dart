import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'api.dart'; // 🔥 1. Import your central API config

class CompanyService {
  // 🔥 2. DELETE: static const String baseUrl = "http://127.0.0.1:8000/api";
  // It will now use the "baseUrl" variable from your api.dart file automatically.

  static const storage = FlutterSecureStorage();

  static Future<List> getAllCompanies() async {
    final token = await storage.read(key: "token");
    
    // 🔥 3. Ensure the variable name matches what's in api.dart
    final response = await http.get(
      Uri.parse("$baseUrl/companies/system/list/"), 
      headers: {"Authorization": "Bearer $token"},
    );
    
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      print("Error: ${response.statusCode} - ${response.body}");
      return [];
    }
  }

  static Future<bool> approveCompany(int id) async {
    final token = await storage.read(key: "token");
    final response = await http.post(
      Uri.parse("$baseUrl/companies/$id/approve/"),
      headers: {"Authorization": "Bearer $token"},
    );
    return response.statusCode == 200;
  }
}