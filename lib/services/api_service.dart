import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category_model.dart';
import '../models/service_request.dart';
import '../models/user_model.dart';

class RegisterResult {
  UserModel? user;
  String message;

  RegisterResult({required this.user, required this.message});
}

class ApiService {
  // For Android Emulator use 10.0.2.2 instead of localhost.
  // If your folder name changes, change it here too.
  static const String baseUrl = 'http://10.0.2.2/UniServe_Flutter_Project/api';

  static Future<UserModel?> login(String email, String password) async {
    try {
      final url = Uri.parse('$baseUrl/login.php');
      final response = await http.post(url, body: {
        'email': email,
        'password': password,
      }).timeout(const Duration(seconds: 10));

      final data = jsonDecode(response.body);
      if (data['success'] == true) {
        return UserModel.fromJson(data['user']);
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  static Future<RegisterResult> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final url = Uri.parse('$baseUrl/register.php');
      final response = await http.post(url, body: {
        'full_name': fullName,
        'email': email,
        'password': password,
      }).timeout(const Duration(seconds: 10));

      final data = jsonDecode(response.body);
      if (data['success'] == true) {
        return RegisterResult(
          user: UserModel.fromJson(data['user']),
          message: data['message'].toString(),
        );
      }
      return RegisterResult(user: null, message: data['message'].toString());
    } catch (e) {
      return RegisterResult(user: null, message: 'Connection error. Check API URL.');
    }
  }

  static Future<List<CategoryModel>> getCategories() async {
    List<CategoryModel> categories = [];
    try {
      final url = Uri.parse('$baseUrl/get_categories.php');
      final response = await http.get(url).timeout(const Duration(seconds: 10));
      final data = jsonDecode(response.body);
      if (data['success'] == true) {
        for (var item in data['data']) {
          categories.add(CategoryModel.fromJson(item));
        }
      }
    } catch (e) {
      return categories;
    }
    return categories;
  }

  static Future<List<ServiceRequest>> getRequests({
    required int userId,
    required String role,
  }) async {
    List<ServiceRequest> requests = [];
    try {
      final url = Uri.parse('$baseUrl/get_requests.php?user_id=$userId&role=$role');
      final response = await http.get(url).timeout(const Duration(seconds: 10));
      final data = jsonDecode(response.body);
      if (data['success'] == true) {
        for (var item in data['data']) {
          requests.add(ServiceRequest.fromJson(item));
        }
      }
    } catch (e) {
      return requests;
    }
    return requests;
  }

  static Future<Map<String, dynamic>> getDashboardData({
    required int userId,
    required String role,
  }) async {
    try {
      final url = Uri.parse('$baseUrl/dashboard.php?user_id=$userId&role=$role');
      final response = await http.get(url).timeout(const Duration(seconds: 10));
      return jsonDecode(response.body);
    } catch (e) {
      return {
        'success': false,
        'total': 0,
        'pending': 0,
        'in_progress': 0,
        'solved': 0,
        'rejected': 0,
        'urgent': 0,
        'message': 'Connection error'
      };
    }
  }

  static Future<List<UserModel>> getStudents() async {
    List<UserModel> students = [];
    try {
      final url = Uri.parse('$baseUrl/get_students.php');
      final response = await http.get(url).timeout(const Duration(seconds: 10));
      final data = jsonDecode(response.body);
      if (data['success'] == true) {
        for (var item in data['data']) {
          students.add(UserModel.fromJson(item));
        }
      }
    } catch (e) {
      return students;
    }
    return students;
  }

  static Future<bool> addRequest({
    required int userId,
    required int categoryId,
    required String title,
    required String description,
    required String location,
    required String priority,
    required bool urgent,
  }) async {
    try {
      final url = Uri.parse('$baseUrl/add_request.php');
      final response = await http.post(url, body: {
        'user_id': userId.toString(),
        'category_id': categoryId.toString(),
        'title': title,
        'description': description,
        'location': location,
        'priority': priority,
        'urgent': urgent ? '1' : '0',
      }).timeout(const Duration(seconds: 10));

      final data = jsonDecode(response.body);
      return data['success'] == true;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> updateRequest({
    required int requestId,
    required String title,
    required String description,
    required String location,
    required String priority,
    required bool urgent,
    required String status,
    required String adminNote,
    required String assignedOffice,
  }) async {
    try {
      final url = Uri.parse('$baseUrl/update_request.php');
      final response = await http.post(url, body: {
        'request_id': requestId.toString(),
        'title': title,
        'description': description,
        'location': location,
        'priority': priority,
        'urgent': urgent ? '1' : '0',
        'status': status,
        'admin_note': adminNote,
        'assigned_office': assignedOffice,
      }).timeout(const Duration(seconds: 10));

      final data = jsonDecode(response.body);
      return data['success'] == true;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> deleteRequest(int requestId) async {
    try {
      final url = Uri.parse('$baseUrl/delete_request.php');
      final response = await http.post(url, body: {
        'request_id': requestId.toString(),
      }).timeout(const Duration(seconds: 10));

      final data = jsonDecode(response.body);
      return data['success'] == true;
    } catch (e) {
      return false;
    }
  }
}
