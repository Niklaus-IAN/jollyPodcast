import 'package:jollyapp/data/models/login_response.dart';
import 'package:jollyapp/data/services/api_service.dart';
import 'package:jollyapp/utils/constants.dart';
import 'package:dio/dio.dart';

class AuthService {
  final ApiService _apiService = ApiService();

  Future<LoginResponse> login(String phoneNumber, String password) async {
    final formData = FormData.fromMap({
      'phone_number': phoneNumber,
      'password': password,
    });

    final response = await _apiService.post(
      ApiConstants.loginEndpoint,
      data: formData,
      options: Options(
        headers: {
          'Content-Type': 'multipart/form-data',
        },
      ),
    );

    return LoginResponse.fromJson(response.data);
  }
}

