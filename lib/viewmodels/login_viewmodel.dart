import 'package:flutter/foundation.dart';
import 'package:jollyapp/data/models/login_response.dart';
import 'package:jollyapp/data/repositories/auth_repository.dart';
import 'package:jollyapp/utils/app_exceptions.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthRepository _authRepository = AuthRepository();

  bool _isLoading = false;
  String? _errorMessage;
  LoginResponse? _loginResponse;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  LoginResponse? get loginResponse => _loginResponse;
  bool get isLoggedIn => _loginResponse?.success ?? false;

  Future<bool> login(String phoneNumber, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _loginResponse = await _authRepository.login(phoneNumber, password);
      _isLoading = false;
      notifyListeners();

      if (_loginResponse?.success ?? false) {
        return true;
      } else {
        _errorMessage = _loginResponse?.message ?? 'Login failed';
        notifyListeners();
        return false;
      }
    } on AppException catch (e) {
      _errorMessage = e.message;
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = 'An unexpected error occurred: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

