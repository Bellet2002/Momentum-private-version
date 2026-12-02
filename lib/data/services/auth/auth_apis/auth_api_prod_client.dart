import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:momentum/domain/models/currentUser.dart';

import '../login_request/google_login_request.dart';
import '../login_request/login_request.dart';
import '../login_request/register_request.dart';
import '../login_response/login_response.dart';
import 'auth_api_client.dart';

class AuthApiClientProd extends AuthApiClient {
  final String baseUrl = "https://group-2-75.pvt.dsv.su.se/api";

  @override
  Future<LoginResponse> login(LoginRequest request) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': request.email,
        'password': request.password,
      }),
    );

    return _handleLoginResponse(response);
  }

  @override
  Future<LoginResponse> register(RegisterRequest request) async {
    final signupResponse = await http.post(
      Uri.parse('$baseUrl/auth/signup'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(request.toJson()),
    );

    if (signupResponse.statusCode >= 400) {
      String message =  "Signup failed: ${signupResponse.statusCode} ${signupResponse.body}";

      if (signupResponse.statusCode == 500) {
        message = "Email or username already exists";
      }

      throw Exception(message);
    }

    final response = await login(LoginRequest(
      email: request.email,
      password: request.password)
    );

    return response;
  }

  @override
  Future<LoginResponse> googleLogin(GoogleLoginRequest request) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/google'),
      headers: {'Content-Type': 'application/json'},
      body: request.idToken,
    );

    return _handleLoginResponse(response);
  }

  LoginResponse _handleLoginResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      final data = jsonDecode(response.body);

      final token = data['token'];
      final expiresIn = data['expiresIn'];

      if (token == null || token.toString().isEmpty) {
        throw Exception("Backend error: token is null or empty");
      }

      return LoginResponse(
        token: token,
        duration: expiresIn ?? 0,
      );
    }

    throw Exception(
      'Auth failed: ${response.statusCode} ${response.body}',
    );
  }

  @override
  Future<CurrentUser> getCurrentUser({
    required String token,
  }) async {
    final response = await http.get(
      Uri.parse('$baseUrl/user/me'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final json = jsonDecode(response.body) as Map<String, Object?>;

      return CurrentUser.fromJson(json);
    }

    throw Exception(
      'Could not get current user: ${response.statusCode} ${response.body}',
    );
  }
}