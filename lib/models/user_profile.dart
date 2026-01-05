class UserProfile {
  final int? login;
  final String? name;
  final String? email;
  final String? phone;
  final String? country;
  final String? currency;

  UserProfile({
    this.login,
    this.name,
    this.email,
    this.phone,
    this.country,
    this.currency,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      login: json['login'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      country: json['country'],
      currency: json['currency'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'login': login,
      'name': name,
      'email': email,
      'phone': phone,
      'country': country,
      'currency': currency,
    };
  }
}
