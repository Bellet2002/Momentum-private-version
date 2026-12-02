import 'package:flutter/material.dart';
import 'package:momentum/data/services/auth/auth_apis/auth_api_client.dart';
import 'package:momentum/data/services/auth/google_auth_service.dart';
import 'package:momentum/data/services/auth/login_request/google_login_request.dart';
import 'package:momentum/data/services/auth/login_request/register_request.dart';
import 'package:momentum/domain/models/currentUser.dart';

import '../../services/auth/secure_storage_service.dart';
import 'result.dart';
import '../../services/auth/login_request/login_request.dart';
import '../../services/auth/login_response/login_response.dart';

class AuthRepository extends ChangeNotifier {
  final AuthApiClient _apiClient;
  final SecureStorageService _storage;
  final GoogleAuthService _googleAuthService = GoogleAuthService();

  AuthRepository(
    this._apiClient,
    this._storage,
  );

  CurrentUser? _currentUser;

  CurrentUser? get currentUser => _currentUser;
  int? get currentUserId => _currentUser?.id;

  bool _isAuthorized = false;
  String? authMessage;

  bool get isAuthorized => _isAuthorized;

  Future<Result<LoginResponse>> login(String email, String password) async {
    try {
      final response = await _apiClient.login(
        LoginRequest(email: email, password: password),
      );

      await _storage.saveToken(response.token, DateTime.now().add(Duration(milliseconds: response.duration)));

      _currentUser = await _apiClient.getCurrentUser(
        token: response.token,
      );

      _isAuthorized = true;
      notifyListeners();

      return Result.ok(response);
    } catch (e) {
      return Result.error(Exception(e.toString()));
    }
  }

  Future<Result<LoginResponse>> loginWithGoogle() async {
    try {
      final googleToken = await _googleAuthService.signInWithGoogle();

      if (googleToken == null) {
        return Result.error(Exception("User cancelled login"));
      }

      final response = await _apiClient.googleLogin(
        GoogleLoginRequest(idToken: googleToken),
      );

      _currentUser = await _apiClient.getCurrentUser(
        token: response.token,
      );

      await _storage.saveToken(response.token, DateTime.now().add(Duration(milliseconds: response.duration)));

      _isAuthorized = true;
      notifyListeners();

      return Result.ok(response);
    } catch (e) {
      return Result.error(e is Exception ? e : Exception(e.toString()));
    }
  }

  Future<Result<LoginResponse>> register(String email, String password, String name) async {
    try {
      final response = await _apiClient.register(
        RegisterRequest(email: email, password: password, name: name),
      );

      await _storage.saveToken(response.token, DateTime.now().add(Duration(milliseconds: response.duration)));

      _currentUser = await _apiClient.getCurrentUser(
        token: response.token,
      );

      _isAuthorized = true;
      notifyListeners();

      return Result.ok(response);
    } catch (e) {
      return Result.error(e is Exception ? e : Exception(e.toString()));
    }
  }

  Future<void> logout() async {
    await _storage.clearToken();

    _currentUser = null;
    _isAuthorized = false;
    notifyListeners();
  }

  Future<String> fetch() async {
    final token = await _storage.getToken();

    if (token == null) {
      authMessage = "Session expired. Please log in again.";

      _isAuthorized = false;
      notifyListeners();

      throw Exception("Session expired");
    }

    return token;
  }

  Future<void> restoreSession() async {
    final token = await _storage.getToken();

    if (token == null) {
      _isAuthorized = false;
      _currentUser = null;
      notifyListeners();
      return;
    }

    try {
      _currentUser = await _apiClient.getCurrentUser(
        token: token,
      );

      _isAuthorized = true;
    } catch (e) {
      await _storage.clearToken();
      _currentUser = null;
      _isAuthorized = false;
    }

    notifyListeners();
  }
}