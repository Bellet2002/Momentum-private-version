import 'package:momentum/data/services/auth/login_request/google_login_request.dart';
import 'package:momentum/data/services/auth/login_request/login_request.dart';
import 'package:momentum/data/services/auth/login_request/register_request.dart';
import 'package:momentum/data/services/auth/login_response/login_response.dart';
import 'package:momentum/domain/models/currentUser.dart';

abstract class AuthApiClient {
  Future<LoginResponse> login(LoginRequest request);
  Future<LoginResponse> googleLogin(GoogleLoginRequest request);
  Future<LoginResponse> register(RegisterRequest request);

  Future<CurrentUser> getCurrentUser({
    required String token,
  });
}