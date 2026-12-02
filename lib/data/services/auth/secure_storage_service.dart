import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  final storage = FlutterSecureStorage();

  static const tokenKey = "token";
  static const expirationKey = "token_expiration";

  Future<void> saveToken(String token, DateTime expiry) async {
    await storage.write(key: tokenKey, value: token);
    await storage.write(
      key: expirationKey,
      value: expiry.toIso8601String(),
    );
  }

  Future<String?> getToken() async {
    final expiryString = await storage.read(key: expirationKey);

    if (expiryString == null) {
      return null;
    }

    final expiry = DateTime.parse(expiryString);

    if (DateTime.now().isAfter(expiry)) {
      await clearToken();
      return null;
    }

    return await storage.read(key: "token");
  }

  Future<void> clearToken() async {
    await storage.delete(key: tokenKey);
    await storage.delete(key: expirationKey);
  }

  Future<bool> loadSession() async {
    final token = await storage.read(key: "token");

    if (token == null) return false;

    return true;
  }
}