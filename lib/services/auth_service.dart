import 'package:cryptoandcoapp/api/model/login_model.dart';
import 'package:cryptoandcoapp/api/model/CommonResponse.dart';
import 'package:cryptoandcoapp/api/model/register_data.dart';
import 'package:cryptoandcoapp/services/api_client.dart';

class AuthService {
  final ApiClient _apiClient = ApiClient();

  Future<LoginData> login({
    required String email,
    required String password,
    required String deviceType,
    required String deviceToken,
    required String deviceId,
    String ip = "161.161.1.11", 
  }) async {
    try {
      final response = await _apiClient.dio.post("login", data: {
        "email": email,
        "password": password,
        "device_type": deviceType.toLowerCase(),
        "device_token": deviceToken,
        "device_id": deviceId,
        "ip": ip,
        "remember_me": "1"
      });
      return LoginData.fromJson(response.data);
    } catch (e) {
      throw Exception('Login Failed: $e');
    }
  }

  Future<LoginData> phoneLogin({
    required String phone,
    required String password,
    required String deviceType,
    required String deviceToken,
    required String deviceId,
    String ip = "161.161.1.11",
  }) async {
    try {
      final response = await _apiClient.dio.post("login", data: {
        "phone": phone,
        "password": password,
        "device_type": deviceType.toLowerCase(),
        "device_token": deviceToken,
        "device_id": deviceId,
        "ip": ip,
        "remember_me": "1"
      });
      return LoginData.fromJson(response.data);
    } catch (e) {
      throw Exception('Phone Login Failed: $e');
    }
  }

  Future<RegisterData> register({
    required String name,
    required String email,
    required String username,
    required String password,
    required String confirmPassword,
    required String deviceType,
    required String deviceId,
    required String deviceToken,
  }) async {
    try {
      final response = await _apiClient.dio.post("register", data: {
        "username": username,
        "email": email,
        "fullname": name,
        "password": password,
        "password_confirmation": confirmPassword,
        "mobiletype": deviceType.toLowerCase(),
        "device_token": deviceToken,
        "referral_id": "",
      });
      return RegisterData.fromJson(response.data);
    } catch (e) {
      throw Exception('Register Failed: $e');
    }
  }

  Future<CommonResponse> forgotPassword(String email) async {
    try {
      final response = await _apiClient.dio.post("forgotpwd", data: {
        "email": email,
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Forgot Password Failed: $e');
    }
  }

  Future<CommonResponse> resetPassword({
    required String email,
    required String otp,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      final response = await _apiClient.dio.post("resetPassword", data: {
        "email": email,
        "verification_code": otp,
        "password": password,
        "password_confirmation": confirmPassword
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Reset Password Failed: $e');
    }
  }

  Future<CommonResponse> deleteUser() async {
    try {
      final response = await _apiClient.dio.get("deleteApi");
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Delete User Failed: $e');
    }
  }
}
