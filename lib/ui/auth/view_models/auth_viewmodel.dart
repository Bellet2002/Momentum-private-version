import 'package:flutter/material.dart';
import 'package:momentum/data/repositories/auth/auth_repository.dart';
import 'package:momentum/data/repositories/auth/result.dart';
import 'package:momentum/data/services/auth/login_response/login_response.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository _authRepository;

  AuthViewModel(this._authRepository);

  bool isLoading = false;
  String? errorMessage;

  Future<void> login(String email, String password) async {
    /*if (_isAuthenticated) {
      errorMessage = "Already logged in";
      notifyListeners();
      return;
    }*/
    isLoading = true;
    notifyListeners();

    if (email.isEmpty || password.isEmpty) {
      errorMessage = "Please fill all fields";
      isLoading = false;
      notifyListeners();
      return;
    }

    final result = await _authRepository.login(email, password);

    switch (result) {
      case Ok<LoginResponse>():
        //await loadSession();
        errorMessage = null;
        break;
      case Error<LoginResponse>(error: final e):
        if (e.toString().contains("Invalid credentials")) {
          errorMessage = "Wrong email or password";
        } else {
          errorMessage = "Something went wrong. Try again.";
        }
        break;
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> googleLogin() async {
    isLoading = true;
    notifyListeners();

    final result = await _authRepository.loginWithGoogle();

    switch (result) {
      case Ok<LoginResponse>():
        break;
      case Error<LoginResponse>(error: final e):
        errorMessage = "Something went wrong";
        print(e.toString());
        break;
    }

    isLoading = false;
    notifyListeners();
  }

  /*Future<void> loadSession() async {
    final result = await _authRepository.fetch();

    switch (result) {
      case Ok<String?>():
        _sessionToken = result.value;
        _isAuthenticated = result.value != null;
        break;

      case Error<String?>():
        print('Failed to load token $result.error.toString()');
        break;
    }

    notifyListeners();
  }*/

  Future<void> register(
    String name,
    String email,
    String password,
    ) async {
    isLoading = true;
    notifyListeners();

    final result = await _authRepository.register(email, password, name);

    switch (result) {
      case Ok<LoginResponse>():
        //await loadSession();
        print("Registration completed. $name logged in.");
        break;
      case Error<LoginResponse>(error: final e):
        errorMessage = e.toString();
        print('Failed to register: $e.toString()');
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> logout() async {
    isLoading = true;
    notifyListeners();

    await _authRepository.logout();
    print("User logged out.");

    isLoading = false;
    errorMessage = null;
    notifyListeners();
  }

  void consumeAuthMessage() {
    errorMessage = _authRepository.authMessage;
    _authRepository.authMessage = null;
  }

  void clearError() {
    errorMessage = null;
    notifyListeners();
  }
}