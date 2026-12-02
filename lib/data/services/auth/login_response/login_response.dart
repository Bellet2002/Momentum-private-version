class LoginResponse {
  final String token;
  final int duration;

  LoginResponse({
    required this.token,
    required this.duration});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json['token'] as String,
      duration: json['expiresIn'] as int,
    );
  }
}