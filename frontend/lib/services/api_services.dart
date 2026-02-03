import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/auth_storage.dart';
import '../models/account.dart';
import '../models/profile_header.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:8080';

  // POST /login
  Future<String> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username,
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body)['access_token'];
    }

    throw Exception('Invalid username or password');
  }

  // GET /api/customer/check
  // Future<bool> checkCustomerByMobile(String mobile) async {
  //   final token = await AuthStorage.getToken();
  //   if (token == null) {
  //     throw Exception('Token missing');
  //   }

  //   final response = await http.get(
  //     Uri.parse('$baseUrl/api/customer/check?mobile=$mobile'),
  //     headers: {
  //       'Authorization': 'Bearer $token',
  //     },
  //   );

  //   if (response.statusCode == 200) {
  //     final data = jsonDecode(response.body);
  //     return data['exists'] == true;
  //   }

  //   if (response.statusCode == 404) {
  //     return false;
  //   }

  //   throw Exception('Server error');
  // }
  

  Future<Account> fetchAccount() async {
    final token = await AuthStorage.getToken();

    final response = await http.get(
      Uri.parse('$baseUrl/api/accounts'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      return Account.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load account');
    }
  }
  Future<ProfileHeader> fetchProfileHeader() async {
  final token = await AuthStorage.getToken();

  final response = await http.get(
    Uri.parse('$baseUrl/api/profile/header'),
    headers: {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    },
  );

  if (response.statusCode == 200) {
    return ProfileHeader.fromJson(jsonDecode(response.body));
  } else {
    throw Exception('Failed to load profile header');
  }
}
}
