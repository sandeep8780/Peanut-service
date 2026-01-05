class AuthResponse {
  final bool result;
  final String? token;

  AuthResponse({required this.result, this.token});

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      result: json['result'] ?? false,
      token: json['token'],
    );
  }
}
