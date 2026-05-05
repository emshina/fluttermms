
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'api.dart';

class AuthService {

  static const storage = FlutterSecureStorage();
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
  // LOGIN
  static Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  }) async {

    final url = Uri.parse("$baseUrl/auth/login/");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "username": username,
        "password": password,
      }),
    );

    return jsonDecode(response.body);
  }
  // ACCEPT INVITE (CREATE ADMIN)
  static Future<Map<String, dynamic>> acceptInvite({
    required String token,
    required String email,
    required String password,
  }) async {

    final url = Uri.parse("$baseUrl/companies/invite/accept/$token/");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    return jsonDecode(response.body);
  }
  static Future<Map<String, dynamic>> createManager({
      required String name,
      required String email,
    }) async {
      final url = Uri.parse("$baseUrl/auth/create-manager/");
      
      // FETCH THE SAVED TOKEN
      final token = await storage.read(key: "token");

      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode({
          "name": name,
          "email": email,
        }),
      );

      return jsonDecode(response.body);
    }


    static Future<List<dynamic>> getManagers() async {
      final url = Uri.parse("$baseUrl/auth/managers/");
      final token = await storage.read(key: "token");

      final response = await http.get(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return []; // Return empty list on error
      }
    }

    // lib/services/auth_service.dart

    static Future<Map<String, dynamic>> createDepartment({required String deptName}) async {
      final token = await storage.read(key: "token");
      final url = Uri.parse("$baseUrl/core/departments/create/"); // <--- Ensure / at the end

      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token", // <--- Space after Bearer is critical
        },
        body: jsonEncode({"dept_name": deptName}),
      );

      return jsonDecode(response.body);
    }

  static Future<List<dynamic>> getDepartments() async {

    final token = await storage.read(key: "token");

    final url = Uri.parse("$baseUrl/core/departments/");

    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer $token",
      },
    );

    return jsonDecode(response.body);
  }

  static Future<void> deleteDepartment(int id) async {

    final token = await storage.read(key: "token");

    final url = Uri.parse("$baseUrl/core/departments/$id/delete/");

    await http.delete(
      url,
      headers: {
        "Authorization": "Bearer $token",
      },
    );
  }
  static Future<Map<String, dynamic>> updateDepartment(int id, String name) async {
    final token = await storage.read(key: "token");
    final url = Uri.parse("$baseUrl/core/departments/$id/update/");

    final response = await http.put(
      url,
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "dept_name": name,
      }),
    );

    return jsonDecode(response.body);
  }

  // lib/services/auth_service.dart

  static Future<Map<String, dynamic>> createKitchen({
    required String name,
    required String location,
    int? managerId,
  }) async {
    final token = await storage.read(key: "token");
    final url = Uri.parse("$baseUrl/core/kitchens/create/");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "kitchen_name": name,
        "location": location,
        "manager_id": managerId,
      }),
    );

    return jsonDecode(response.body);
  }

  // You also need this for the dropdown to work!
  static Future<List<dynamic>> getManagersDropdown() async {
    final token = await storage.read(key: "token");
    final url = Uri.parse("$baseUrl/core/managers/dropdown/");

    final response = await http.get(
      url,
      headers: {"Authorization": "Bearer $token"},
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    return [];
  }

  static Future<List<dynamic>> getKitchens() async {
    final token = await storage.read(key: "token");

    final url = Uri.parse("$baseUrl/core/kitchens/");

    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer $token",
      },
    );

    return jsonDecode(response.body);
  }
  static Future<void> deleteKitchen(int id) async {
    final token = await storage.read(key: "token");

    final url = Uri.parse("$baseUrl/core/kitchens/$id/delete/");

    await http.delete(
      url,
      headers: {
        "Authorization": "Bearer $token",
      },
    );
  }
  static Future<void> updateKitchen({
    required int id,
    required String name,
    required String location,
    int? managerId,
  }) async {

    final token = await storage.read(key: "token");

    final url = Uri.parse("$baseUrl/core/kitchens/$id/update/");

    await http.put(
      url,
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "kitchen_name": name,
        "location": location,
        "manager_id": managerId,
      }),
    );
  }
  static Future<List<dynamic>> getDepartmentsDropdown() async {
    final token = await storage.read(key: "token");
    final url = Uri.parse("$baseUrl/core/departments/dropdown/");

    final response = await http.get(
      url, headers: {"Authorization": "Bearer $token"},
    );

    return (response.statusCode == 200) ? jsonDecode(response.body) : [];
  }
  // lib/services/auth_service.dart

  static Future<Map<String, dynamic>> createEmployee({
    required String name,
    required String empCode, // <--- Ensure this is exactly 'empCode'
    required int departmentId,
    required String expiryDate,
  }) async {
    final token = await storage.read(key: "token");
    final url = Uri.parse("$baseUrl/core/employees/create/");

    final response = await http.post(
      url,
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "name": name,
        "emp_code": empCode, // This is the key the Django Backend expects
        "department_id": departmentId,
        "expiry_date": expiryDate,
      }),
    );

    return jsonDecode(response.body);
  }
  static Future<List<dynamic>> getEmployees() async {
    final token = await storage.read(key: "token");

    final url = Uri.parse("$baseUrl/core/employees/");

    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer $token",
      },
    );

    return jsonDecode(response.body);
  }
  static Future<void> updateEmployee({
    required int id,
    required String name,
    required int departmentId,
    required String expiryDate,
    required bool isActive,
  }) async {

    final token = await storage.read(key: "token");

    final url = Uri.parse("$baseUrl/core/employees/$id/update/");

    await http.put(
      url,
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "name": name,
        "department_id": departmentId,
        "expiry_date": expiryDate,
        "is_active": isActive,
      }),
    );
  }
  static Future<void> deleteEmployee(int id) async {
    final token = await storage.read(key: "token");

    final url = Uri.parse("$baseUrl/core/employees/$id/delete/");

    await http.delete(
      url,
      headers: {
        "Authorization": "Bearer $token",
      },
    );
  }
  static Future<Map<String, dynamic>> createMeal({
    required String name,
    required int startHour,
    required int endHour,
    required double price,
  }) async {

    final token = await storage.read(key: "token");

    final url = Uri.parse("$baseUrl/core/meals/create/");

    final response = await http.post(
      url,
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "name": name,
        "start_hour": startHour,
        "end_hour": endHour,
        "price": price,
      }),
    );

    return jsonDecode(response.body);
  }

  static Future<List<dynamic>> getMeals() async {
    final token = await storage.read(key: "token");

    final url = Uri.parse("$baseUrl/core/meals/");

    final response = await http.get(
      url,
      headers: {"Authorization": "Bearer $token"},
    );

    return jsonDecode(response.body);
  }

  static Future<void> updateMeal({
    required int id,
    required String name,
    required int startHour,
    required int endHour,
    required double price,
    required bool isActive,
  }) async {

    final token = await storage.read(key: "token");

    final url = Uri.parse("$baseUrl/core/meals/$id/update/");

    await http.put(
      url,
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "name": name,
        "start_hour": startHour,
        "end_hour": endHour,
        "price": price,
        "is_active": isActive,
      }),
    );
  }

  static Future<void> deleteMeal(int id) async {
    final token = await storage.read(key: "token");

    final url = Uri.parse("$baseUrl/core/meals/$id/delete/");

    await http.delete(
      url,
      headers: {"Authorization": "Bearer $token"},
    );
  }
static Future<bool> approveManager(int id) async {
  final token = await storage.read(key: "token");

  // ✅ Use 'auth' because that is how it's defined in your main urls.py
  // ✅ Ensure the trailing slash / is at the very end
  final url = Uri.parse("$baseUrl/auth/managers/$id/approve/"); 

  final response = await http.post(
    url,
    headers: {
      "Authorization": "Bearer $token",
      "Content-Type": "application/json",
    },
  );

  print("Response status: ${response.statusCode}");
  return response.statusCode == 200;
}

static Future<Map<String, dynamic>> acceptManagerInvite({
  required String email,
  required String password,
}) async {

  final url = Uri.parse("$baseUrl/core/managers/accept-invite/");

  final response = await http.post(
    url,
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({
      "email": email,
      "password": password,
    }),
  );

  return jsonDecode(response.body);
}
static Future<Map<String, dynamic>> validateScan({
  required String empCode,
  required int mealTypeId,
  required int kitchenId,
}) async {
  final token = await storage.read(key: "token");
  // Ensure the path matches your project's URL structure (api/core/ or api/auth/)
  final url = Uri.parse("$baseUrl/core/scan/validate/");

  final response = await http.post(
    url,
    headers: {
      "Authorization": "Bearer $token",
      "Content-Type": "application/json",
    },
    body: jsonEncode({
      "emp_code": empCode,
      "meal_type_id": mealTypeId,
      "kitchen_id": kitchenId,
    }),
  );

  return jsonDecode(response.body);
}

static Future<Map<String, dynamic>> createAdminInvite({
  required int companyId,
  required String email,
}) async {

  final url = Uri.parse("$baseUrl/companies/$companyId/invite/");

  final token = await storage.read(key: "token");

  final response = await http.post(
    url,
    headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    },
    body: jsonEncode({
      "email": email,
    }),
  );

  return jsonDecode(response.body);
}
}