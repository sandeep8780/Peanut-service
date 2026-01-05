import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class AuthProvider extends ChangeNotifier {
  final _storage = const FlutterSecureStorage();
  String? token;
  int? login;

  bool get isLoggedIn => token != null;

  Future<void> loginUser(int loginId, String password) async {
    final res = await http.post(
      Uri.parse(
          "https://peanut.ifxdb.com/api/ClientCabinetBasic/IsAccountCredentialsCorrect"),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "login": loginId,
        "password": password,
      }),
    );

    final data = jsonDecode(res.body);

    if (data['result'] == true) {
      token = data['token'];
      login = loginId;

      await _storage.write(key: 'token', value: token);
      await _storage.write(key: 'login', value: loginId.toString());

      notifyListeners();
    } else {
      throw Exception("Login failed");
    }
  }

  Future<void> loadSession() async {
    token = await _storage.read(key: 'token');
    final loginStr = await _storage.read(key: 'login');
    if (loginStr != null) login = int.parse(loginStr);
    notifyListeners();
  }

  Future<void> logout() async {
    await _storage.deleteAll();
    token = null;
    login = null;
    notifyListeners();
  }
}
