import 'package:momentum/data/services/auth/auth_apis/auth_api_client.dart';
import 'package:momentum/data/services/auth/login_request/google_login_request.dart';
import 'package:momentum/data/services/auth/login_request/register_request.dart';
import 'package:momentum/domain/models/currentUser.dart';

import '../login_request/login_request.dart';
import '../login_response/login_response.dart';

class AuthApiClientMock extends AuthApiClient {
  
  @override
  Future<LoginResponse> login(LoginRequest request) async {
    await Future.delayed(const Duration(seconds: 2));

    if (request.email == "test" &&
        request.password == "1234") {
      return LoginResponse(token: "mock_token_abc123", duration: 360000);
    }

    throw Exception("Invalid credentials");
  }

  @override
  Future<LoginResponse> googleLogin(GoogleLoginRequest request) async {
    await Future.delayed(const Duration(seconds: 2));

    if (request.idToken.isNotEmpty) {
      return LoginResponse(token: "mock_google_token", duration: 360000);
    }

    throw Exception("Invalid Google token");
  }

  @override
  Future<LoginResponse> register(RegisterRequest request) async {
    await Future.delayed(const Duration(seconds: 2));

    if (request.email.isNotEmpty && request.password.isNotEmpty) {
      return LoginResponse(token: "mock_register_token", duration: 360000);
    }

    throw Exception("Invalid registration data");
  }

  @override
  Future<CurrentUser> getCurrentUser({
    required String token,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));

    if (token.isEmpty) {
      throw Exception("No token provided");
    }

    return const CurrentUser(
      id: 1,
      email: "test",
      userName: "Thomas Ekström",
      profilePictureUrl: null,
    );
  }
}