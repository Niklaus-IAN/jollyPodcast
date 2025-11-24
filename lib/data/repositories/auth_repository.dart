import 'package:jollyapp/data/models/login_response.dart';
import 'package:jollyapp/data/services/auth_service.dart';
import 'package:jollyapp/utils/app_exceptions.dart';
import 'package:jollyapp/utils/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  final AuthService _authService = AuthService();

  Future<LoginResponse> login(String phoneNumber, String password) async {
    try {
      final response = await _authService.login(phoneNumber, password);
      
      if (response.success && response.data?.token != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(StorageKeys.token, response.data!.token!);
      }

      return response;
    } catch (e) {
      if (e is AppException) {
        rethrow;
      }
      throw AppException('Login failed: ${e.toString()}');
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(StorageKeys.token);
    await prefs.remove(StorageKeys.user);
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(StorageKeys.token);
    return token != null && token.isNotEmpty;
  }
}

