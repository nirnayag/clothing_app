import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../data/models/api_response.dart';
import 'api_service_interface.dart';
import 'connectivity_service.dart';

class ApiService extends GetxService implements ApiServiceInterface {
  final String baseUrl;
  final http.Client _httpClient;
  late ConnectivityService _connectivityService;
  
  ApiService({required this.baseUrl}) : _httpClient = http.Client() {
    _connectivityService = Get.find<ConnectivityService>();
  }

  // For testing purposes
  ApiService.withClient({required this.baseUrl, required http.Client client}) 
      : _httpClient = client {
    _connectivityService = Get.find<ConnectivityService>();
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.tokenKey);
  }

  Future<Map<String, String>> _getHeaders({bool requiresAuth = true}) async {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (requiresAuth) {
      final token = await getToken();
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }
    }

    return headers;
  }

  @override
  Future<ApiResponse<T>> get<T>(
    String endpoint, {
    Map<String, dynamic>? queryParams,
    bool requiresAuth = true,
    required T Function(dynamic) fromJson,
  }) async {
    // Check connectivity first
    if (!await _connectivityService.checkConnectivity()) {
      return ApiResponse.error('No internet connection. Please check your network settings and try again.');
    }
    
    try {
      final uri = Uri.parse('$baseUrl$endpoint').replace(
        queryParameters: queryParams,
      );

      final headers = await _getHeaders(requiresAuth: requiresAuth);
      final response = await _httpClient.get(uri, headers: headers);

      return _processResponse(response, fromJson);
    } on SocketException {
      return ApiResponse.error('No internet connection. Please check your network settings and try again.');
    } catch (e) {
      return ApiResponse.error('Failed to process request: $e');
    }
  }

  @override
  Future<ApiResponse<T>> post<T>(
    String endpoint, {
    dynamic body,
    bool requiresAuth = true,
    required T Function(dynamic) fromJson,
  }) async {
    // Check connectivity first
    if (!await _connectivityService.checkConnectivity()) {
      return ApiResponse.error('No internet connection. Please check your network settings and try again.');
    }
    
    try {
      final uri = Uri.parse('$baseUrl$endpoint');
      final headers = await _getHeaders(requiresAuth: requiresAuth);
      
      final response = await _httpClient.post(
        uri,
        headers: headers,
        body: body != null ? jsonEncode(body) : null,
      );

      return _processResponse(response, fromJson);
    } on SocketException {
      return ApiResponse.error('No internet connection. Please check your network settings and try again.');
    } catch (e) {
      return ApiResponse.error('Failed to process request: $e');
    }
  }

  @override
  Future<ApiResponse<T>> put<T>(
    String endpoint, {
    dynamic body,
    bool requiresAuth = true,
    required T Function(dynamic) fromJson,
  }) async {
    // Check connectivity first
    if (!await _connectivityService.checkConnectivity()) {
      return ApiResponse.error('No internet connection. Please check your network settings and try again.');
    }
    
    try {
      final uri = Uri.parse('$baseUrl$endpoint');
      final headers = await _getHeaders(requiresAuth: requiresAuth);
      
      final response = await _httpClient.put(
        uri,
        headers: headers,
        body: body != null ? jsonEncode(body) : null,
      );

      return _processResponse(response, fromJson);
    } on SocketException {
      return ApiResponse.error('No internet connection. Please check your network settings and try again.');
    } catch (e) {
      return ApiResponse.error('Failed to process request: $e');
    }
  }

  @override
  Future<ApiResponse<T>> delete<T>(
    String endpoint, {
    dynamic body,
    bool requiresAuth = true,
    required T Function(dynamic) fromJson,
  }) async {
    // Check connectivity first
    if (!await _connectivityService.checkConnectivity()) {
      return ApiResponse.error('No internet connection. Please check your network settings and try again.');
    }
    
    try {
      final uri = Uri.parse('$baseUrl$endpoint');
      final headers = await _getHeaders(requiresAuth: requiresAuth);
      
      final response = await _httpClient.delete(
        uri,
        headers: headers,
        body: body != null ? jsonEncode(body) : null,
      );

      return _processResponse(response, fromJson);
    } on SocketException {
      return ApiResponse.error('No internet connection. Please check your network settings and try again.');
    } catch (e) {
      return ApiResponse.error('Failed to process request: $e');
    }
  }

  ApiResponse<T> _processResponse<T>(
    http.Response response,
    T Function(dynamic) fromJson,
  ) {
    try {
      final body = jsonDecode(response.body);
      
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return ApiResponse<T>.fromJson(body, fromJson);
      } else {
        final message = body['message'] ?? 'Unknown error occurred';
        return ApiResponse.error(message, statusCode: response.statusCode);
      }
    } catch (e) {
      return ApiResponse.error(
        'Failed to parse response: $e',
        statusCode: response.statusCode,
      );
    }
  }

  void close() {
    _httpClient.close();
  }
}
