import 'dart:io';
import 'package:dio/dio.dart';
import '../../core/network/api_client.dart';
import '../../core/constants/api_constants.dart';

class AuthApiService {
  final ApiClient _apiClient;

  AuthApiService(this._apiClient);

  Future<Response> login(String email, String password, String role, String deviceToken, String type, String socialId) async {
    return await _apiClient.dio.post(
      ApiConstants.loginEndpoint,
      data: {
        'email': email,
        'password': password,
        'role': role,
        'device_token': deviceToken,
        'type': type,
        'social_id': socialId,
      },
    );
  }

  Future<Response> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required String role,
    required String businessName,
    required String informalName,
    required String address,
    required String city,
    required String state,
    required String zipCode,
    required String businessHours,
    required String deviceToken,
    required String type,
    required String socialId,
    required File registrationProof,
  }) async {
    String fileName = registrationProof.path.split('/').last;
    FormData formData = FormData.fromMap({
      'full_name': fullName,
      'email': email,
      'phone': phone,
      'password': password,
      'role': role,
      'business_name': businessName,
      'informal_name': informalName,
      'address': address,
      'city': city,
      'state': state,
      'zip_code': zipCode,
      'business_hours': businessHours,
      'device_token': deviceToken,
      'type': type,
      'social_id': socialId,
      'registration_proof': await MultipartFile.fromFile(registrationProof.path, filename: fileName),
    });

    return await _apiClient.dio.post(
      ApiConstants.registerEndpoint,
      data: formData,
    );
  }

  Future<Response> forgotPassword(String phone) async {
    return await _apiClient.dio.post(
      ApiConstants.forgotPasswordEndpoint,
      data: {'mobile': phone},
    );
  }

  Future<Response> verifyOtp(String otp) async {
    return await _apiClient.dio.post(
      ApiConstants.verifyOtpEndpoint,
      data: {'otp': otp},
    );
  }

  Future<Response> resetPassword(String token, String password, String confirmPassword) async {
    return await _apiClient.dio.post(
      ApiConstants.resetPasswordEndpoint,
      data: {
        'token': token, // Verify response might send a token
        'password': password,
        'cpassword': confirmPassword,
      },
    );
  }
}
