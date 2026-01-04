import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class UserStore {
  UserStore._();
  static final instance = UserStore._();

  final String _baseUrl = 'http://plantcare.atwebpages.com/api';

  /// LOGIN
  Future<User?> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/login.php'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    print('LOGIN RESPONSE: ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['success'] == true) {
        return User.fromJson(data['user']);
      }
    }
    return null;
  }

  /// REGISTER
  Future<bool> register(User user) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/register.php'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(user.toJson()),
    );

    print('REGISTER RESPONSE: ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['success'] == true;
    }
    return false;
  }
}
