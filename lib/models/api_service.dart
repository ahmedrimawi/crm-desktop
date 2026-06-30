import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "https://client-frontend-backend.onrender.com";

  // Login Service
  static Future<Map<String, dynamic>?> login(
    String email,
    String password,
  ) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );

      print("Response is: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }

      return null;
    } catch (e) {
      print(e);
      return null;
    }
  }

  // Get Users List Service
  static Future<Map<String, dynamic>> getUsers() async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/users"));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }

      return {};
    } catch (e) {
      print("GET USERS ERROR: $e");
      return {};
    }
  }

  // Get Users List Count Service
  static Future<Map<String, dynamic>?> getUserStats() async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/users/stats"));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }

      return null;
    } catch (e) {
      print("STATS ERROR: $e");
      return null;
    }
  }

  // CREATE USER
  static Future<Map<String, dynamic>?> createUser({
    required String fullName,
    required String email,
    required int roleId,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/users"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "full_name": fullName,
          "email": email,
          "role_id": roleId,
        }),
      );

      print("CREATE USER STATUS: ${response.statusCode}");
      print("CREATE USER BODY: ${response.body}");

      return jsonDecode(response.body);
    } catch (e) {
      print("CREATE USER ERROR: $e");
      return null;
    }
  }

  // GET ROLES
  static Future<List<dynamic>> getRoles() async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/roles"));

      print("ROLES STATUS: ${response.statusCode}");
      print("ROLES BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data["roles"] ?? [];
      }

      return [];
    } catch (e) {
      print("GET ROLES ERROR: $e");
      return [];
    }
  }

  // SUBMIT FORM
  static Future<bool> submitForm(
    String name,
    int age,
    double salary,
    String department,
  ) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/submit-form"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name,
          "age": age,
          "salary": salary,
          "department": department,
        }),
      );

      print("FORM STATUS: ${response.statusCode}");
      print("FORM BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data["success"] ?? false;
      }

      return false;
    } catch (e) {
      print("Exception: $e");
      return false;
    }
  }

  // GET CHART DATA
  static Future<List<dynamic>> getChartData() async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/chart-data"));

      print("CHART STATUS: ${response.statusCode}");
      print("CHART BODY: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }

      return [];
    } catch (e) {
      print("Exception: $e");
      return [];
    }
  }
}
