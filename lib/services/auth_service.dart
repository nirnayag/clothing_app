import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../core/constants/app_constants.dart';
import '../data/models/api_response.dart';
import '../data/models/auth_model.dart';
import '../data/models/user_model.dart';
import '../data/repositories/hive_repository.dart';
import 'curl_api_service.dart';

class AuthService extends GetxService {
  final CurlApiService _apiService;
  final HiveRepository _hiveRepository;

  AuthService({
    required CurlApiService apiService,
    required HiveRepository hiveRepository,
  }) : _apiService = apiService,
       _hiveRepository = hiveRepository;

  Future<ApiResponse<bool>> sendOtp(String phone) async {
    final response = await _apiService.post<bool>(
      AppConstants.sendOtp,
      body: {'phone': phone},
      requiresAuth: false,
      fromJson: (data) => true,
    );
    return response;
  }

  Future<ApiResponse<AuthResponse>> verifyOtp(String phone, String otp) async {
    try {
      debugPrint('verifyOtp called with phone: $phone, otp: $otp');
      
      // Make the API call
      final response = await _apiService.post<Map<String, dynamic>>(
        AppConstants.verifyOtp,
        body: {'phone': phone, 'otp': otp},
        requiresAuth: false,
        fromJson: (data) => data, // Return raw data without parsing
      );
      
      debugPrint('verifyOtp response received: $response');
      
      // Check if the response is successful
      if (response.success) {
        try {
          debugPrint("ORIGINAL RESPONSE: ${response}");
          debugPrint("RESPONSE DATA TYPE: ${response.data.runtimeType}");
          debugPrint("RESPONSE DATA: ${response.data}");
          
          // Create AuthResponse directly from the raw data
          final Map<String, dynamic> rawData = response.data ?? {};
          
          final String token = rawData['token']?.toString() ?? '';
          final bool isNewUser = rawData['isNewUser'] == true;
          
          User user = User.empty();
          if (rawData['user'] != null && rawData['user'] is Map<String, dynamic>) {
            user = User.fromJson(rawData['user']);
          }
          
          final authResponse = AuthResponse(
            token: token,
            isNewUser: isNewUser,
            user: user,
          );
          
          debugPrint("CREATED AUTH RESPONSE: ${authResponse}");
          
          // Save the auth data
          await _saveAuthData(authResponse);
          
          // Return a successful response
          return ApiResponse<AuthResponse>(
            success: true,
            message: response.message,
            data: authResponse,
            statusCode: response.statusCode,
          );
        } catch (e) {
          // If parsing fails, try to determine if it's a new user or not
          bool isNewUser = false;
          
         
          
          // Create a default response based on what we know
          final defaultResponse = AuthResponse(
            token: '',
            isNewUser: isNewUser,
            user: User.empty(),
          );
          
          // Save the auth data
          await _saveAuthData(defaultResponse);
          
          return ApiResponse<AuthResponse>(
            success: true, // Still consider it a success
            message: response.message,
            data: defaultResponse,
            statusCode: response.statusCode,
          );
        }
      }
      
      // Response was not successful
      return ApiResponse<AuthResponse>(
        success: false,
        message: response.message,
        data: null,
        statusCode: response.statusCode,
      );
    } catch (e) {
      return ApiResponse<AuthResponse>(
        success: false,
        message: 'An error occurred: $e',
        data: null,
        statusCode: 500,
      );
    }
  }

  Future<ApiResponse<AuthResponse>> register({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      debugPrint('register called with name: $name, email: $email, phone: $phone');
      
      // Make the API call with raw data to handle different response formats
      final response = await _apiService.post<Map<String, dynamic>>(
        AppConstants.register,
        body: {
          'name': name,
          'email': email,
          'password': password,
          'phone': phone,
        },
        requiresAuth: false,
        fromJson: (data) => data, // Return raw data without parsing
      );
      
      debugPrint('register response received: $response');
      
      // Check if the response is successful
      if (response.success) {
        try {
          debugPrint("REGISTER RESPONSE: ${response}");
          debugPrint("REGISTER DATA TYPE: ${response.data.runtimeType}");
          debugPrint("REGISTER DATA: ${response.data}");
          
          // Create AuthResponse directly from the raw data
          final Map<String, dynamic> rawData = response.data ?? {};
          
          final String token = rawData['token']?.toString() ?? '';
          
          User user = User.empty();
          if (rawData['user'] != null && rawData['user'] is Map<String, dynamic>) {
            user = User.fromJson(rawData['user']);
          }
          
          // Make sure isNewUser is false since the user just registered
          final authResponse = AuthResponse(
            token: token,
            isNewUser: false, // User just registered, so not new anymore
            user: user,
          );
          
          debugPrint("CREATED REGISTER RESPONSE: ${authResponse}");
          
          // Save the auth data
          await _saveAuthData(authResponse);
          
          // Return a successful response
          return ApiResponse<AuthResponse>(
            success: true,
            message: response.message,
            data: authResponse,
            statusCode: response.statusCode,
          );
        } catch (e) {
          debugPrint('Error parsing register response: $e');
          // If parsing fails, try to create a user from the response data
          User user = User.empty();
          String token = '';
          
          final Map<String, dynamic>? data = response.data;
          if (data != null) {
            // Try to extract token
            token = data['token']?.toString() ?? '';
            
            // Try to extract user data
            if (data['user'] != null && data['user'] is Map<String, dynamic>) {
              final userData = data['user'] as Map<String, dynamic>;
              user = User.fromJson(userData);
            } else {
              // Try to create user from available data
              user = User(
                id: data['id']?.toString() ?? '',
                name: data['name']?.toString() ?? name,
                email: data['email']?.toString() ?? email,
                phone: data['phone']?.toString() ?? phone,
                role: data['role']?.toString() ?? 'user',
                addresses: [],
                createdAt: DateTime.now(),
                updatedAt: DateTime.now(),
              );
            }
          }
          
          debugPrint('Created fallback user: $user with token: ${token.isNotEmpty ? "${token.substring(0, min(10, token.length))}..." : "empty"}');
          
          // Create a default response
          final defaultResponse = AuthResponse(
            token: token,
            isNewUser: false, // User just registered, so not new anymore
            user: user,
          );
          
          // Save the auth data
          await _saveAuthData(defaultResponse);
          
          return ApiResponse<AuthResponse>(
            success: true, // Still consider it a success
            message: response.message,
            data: defaultResponse,
            statusCode: response.statusCode,
          );
        }
      }
      
      // Response was not successful
      return ApiResponse<AuthResponse>(
        success: false,
        message: response.message,
        data: null,
        statusCode: response.statusCode,
      );
    } catch (e) {
      return ApiResponse<AuthResponse>(
        success: false,
        message: 'An error occurred: $e',
        data: null,
        statusCode: 500,
      );
    }
  }

  Future<ApiResponse<User>> getProfile() async {
    return await _apiService.get<User>(
      AppConstants.profile,
      requiresAuth: true,
      fromJson: (data) => User.fromJson(data),
    );
  }

  Future<ApiResponse<User>> updateProfile({
    String? name,
    String? email,
    String? phone,
  }) async {
    final Map<String, dynamic> body = {};
    if (name != null) body['name'] = name;
    if (email != null) body['email'] = email;
    if (phone != null) body['phone'] = phone;

    return await _apiService.put<User>(
      AppConstants.profile,
      body: body,
      requiresAuth: true,
      fromJson: (data) => User.fromJson(data),
    );
  }

  Future<ApiResponse<bool>> logout() async {
    final response = await _apiService.post<bool>(
      AppConstants.logout,
      requiresAuth: true,
      fromJson: (data) => true,
    );

    if (response.success) {
      await _clearAuthData();
    }

    return response;
  }

  Future<void> _saveAuthData(AuthResponse authResponse) async {
    debugPrint('_saveAuthData called with: $authResponse');
    
    // Ensure token is not empty
    if (authResponse.token.isEmpty) {
      debugPrint('Warning: Empty token detected in _saveAuthData');
    } else {
      debugPrint('Token is present: ${authResponse.token.substring(0, 10)}...');
    }
    
    // Debug user data
    debugPrint('User data: id=${authResponse.user.id}, name=${authResponse.user.name}');
    
    await _hiveRepository.saveAuthResponse(authResponse);
    debugPrint('saveAuthResponse completed');
    
    // Verify token was saved
    final savedToken = await _hiveRepository.getToken();
    debugPrint('Retrieved token from storage: ${savedToken != null ? (savedToken.isNotEmpty ? "${savedToken.substring(0, 10)}..." : "empty") : "null"}');
    
    if (savedToken == null || savedToken.isEmpty) {
      debugPrint('Warning: Token not saved properly');
    } else {
      debugPrint('Token saved successfully');
    }
    
    // Verify user was saved
    final savedUser = await _hiveRepository.getUser();
    debugPrint('Retrieved user from storage: ${savedUser != null ? savedUser : "null"}');
  }

  Future<void> _clearAuthData() async {
    await _hiveRepository.clearAuthData();
  }

  Future<bool> isLoggedIn() async {
    return await _hiveRepository.isLoggedIn();
  }

  Future<User?> getCurrentUser() async {
    return await _hiveRepository.getUser();
  }
  
  Future<String?> getToken() async {
    return await _hiveRepository.getToken();
  }
  
  Future<bool> hasValidToken() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }
  
  // Test method to verify token storage
  Future<bool> testTokenStorage() async {
    // Generate a test token
    final testToken = 'test_token_${DateTime.now().millisecondsSinceEpoch}';
    debugPrint('Testing token storage with token: $testToken');
    
    // Create a test auth response
    final testAuthResponse = AuthResponse(
      token: testToken,
      isNewUser: false,
      user: User.empty(),
    );
    
    // Save the auth response
    await _saveAuthData(testAuthResponse);
    
    // Verify the token was saved
    final savedToken = await getToken();
    debugPrint('Retrieved token: ${savedToken ?? "null"}');
    
    // Return true if the token was saved correctly
    return savedToken == testToken;
  }
}
