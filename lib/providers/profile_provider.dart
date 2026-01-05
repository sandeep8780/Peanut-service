import 'package:flutter/material.dart';
import '../core/api_service.dart';
import '../core/api_endpoints.dart';
import '../models/user_profile.dart';

class ProfileProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  UserProfile? _profile;
  bool _isLoading = false;
  String? _error;

  UserProfile? get profile => _profile;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchProfile(int login, String token) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Fetch account information
      final accountResponse = await _apiService.post(
        ApiEndpoints.accountInfo,
        {"login": login},
        token: token,
      );

      // Fetch phone number
      final phoneResponse = await _apiService.post(
        ApiEndpoints.phone,
        {"login": login},
        token: token,
      );

      _profile = UserProfile.fromJson({
        ...accountResponse,
        'phone': phoneResponse['phone'],
      });
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearProfile() {
    _profile = null;
    _error = null;
    notifyListeners();
  }
}
