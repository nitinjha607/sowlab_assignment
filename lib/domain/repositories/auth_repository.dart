import 'dart:io';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/services/auth_api_service.dart';

class AuthRepository {
  final AuthApiService _apiService;

  AuthRepository(this._apiService);

  Future<String?> login(String email, String password) async {
    try {
      final response = await _apiService.login(
        email, 
        password,
        'farmer', 
        '0imfnc8mVLWwsAawjYr4Rx-Af50DDqtlx', 
        'email', 
        '0imfnc8mVLWwsAawjYr4Rx-Af50DDqtlx',
      );
      
      final isSuccess = response.data['success'] == 'true' || response.data['success'] == true;
      if (response.statusCode == 200 && isSuccess && response.data['token'] != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('auth_token', response.data['token']);
        return null; // Success
      }
      return response.data['message'] ?? 'Failed to login';
    } on DioException catch (e) {
      return e.response?.data?['message'] ?? e.message ?? 'Network error';
    }
  }

  Future<String?> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required String businessName,
    required String informalName,
    required String address,
    required String city,
    required String state,
    required String zipCode,
    required String businessHours,
    required File registrationProof,
  }) async {
    try {
      final response = await _apiService.register(
        fullName: fullName,
        email: email,
        phone: phone,
        password: password,
        role: 'farmer',
        businessName: businessName,
        informalName: informalName,
        address: address,
        city: city,
        state: state,
        zipCode: zipCode,
        businessHours: businessHours,
        deviceToken: '0imfnc8mVLWwsAawjYr4Rx-Af50DDqtlx',
        type: 'email',
        socialId: '0imfnc8mVLWwsAawjYr4Rx-Af50DDqtlx',
        registrationProof: registrationProof,
      );

      final isSuccess = response.data['success'] == 'true' || response.data['success'] == true;
      if (response.statusCode == 200 && isSuccess) {
        if (response.data['token'] != null) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('auth_token', response.data['token']);
        }
        return null; // Success
      }
      return response.data['message'] ?? 'Failed to register';
    } on DioException catch (e) {
      return e.response?.data?['message'] ?? e.message ?? 'Network error';
    }
  }

  String? _resetToken;

  Future<String?> forgotPassword(String phone) async {
    try {
      final response = await _apiService.forgotPassword(phone);
      final isSuccess = response.data['success'] == 'true' || response.data['success'] == true;
      if (response.statusCode == 200 && isSuccess) return null;
      return response.data['message'] ?? 'Failed';
    } on DioException catch (e) {
      return e.response?.data?['message'] ?? 'Network error';
    }
  }

  Future<String?> verifyOtp(String otp) async {
    try {
      final response = await _apiService.verifyOtp(otp);
      final isSuccess = response.data['success'] == 'true' || response.data['success'] == true;
      if (response.statusCode == 200 && isSuccess) {
        _resetToken = response.data['token']?.toString();
        // If API doesn't return exactly 'token', let's use the OTP just in case
        _resetToken ??= otp;
        return null;
      }
      return response.data['message'] ?? 'Failed';
    } on DioException catch (e) {
      return e.response?.data?['message'] ?? 'Network error';
    }
  }

  Future<String?> resetPassword(String password, String confirmPassword) async {
    try {
      if (_resetToken == null) return 'Invalid session, please verify OTP again';
      final response = await _apiService.resetPassword(_resetToken!, password, confirmPassword);
      final isSuccess = response.data['success'] == 'true' || response.data['success'] == true;
      if (response.statusCode == 200 && isSuccess) return null;
      return response.data['message'] ?? 'Failed';
    } on DioException catch (e) {
      return e.response?.data?['message'] ?? 'Network error';
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }
}
