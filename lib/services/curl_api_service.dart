import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' hide Response;

import '../data/models/api_response.dart';
import '../data/repositories/hive_repository.dart';
import 'api_service_interface.dart';
import 'connectivity_service.dart';

class CurlApiService extends GetxService implements ApiServiceInterface {
  final String baseUrl;
  final Dio _dio;
  final HiveRepository _hiveRepository;
  final ConnectivityService _connectivityService;

  CurlApiService({
    required this.baseUrl,
    required HiveRepository hiveRepository,
    required ConnectivityService connectivityService,
  }) : _dio = Dio(),
       _hiveRepository = hiveRepository,
       _connectivityService = connectivityService {
    _initDio();
  }

  void _initDio() {
    _dio.options.baseUrl = baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(seconds: 30);
    
  
   
    
    // Add auth interceptor
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        // Add auth token if required
        if (options.extra['requiresAuth'] == true) {
          final token = await _hiveRepository.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
        }
        
        // Add common headers
        options.headers['Content-Type'] = 'application/json';
        options.headers['Accept'] = 'application/json';
        
        return handler.next(options);
      },
      onError: (DioException e, handler) {
        // Handle common errors
        if (e.type == DioExceptionType.connectionTimeout ||
            e.type == DioExceptionType.receiveTimeout ||
            e.type == DioExceptionType.sendTimeout) {
          return handler.resolve(
            Response(
              requestOptions: e.requestOptions,
              data: {
                'success': false,
                'message': 'Connection timeout. Please check your internet connection.',
              },
              statusCode: 408,
            ),
          );
        }
        
        if (e.type == DioExceptionType.connectionError) {
          return handler.resolve(
            Response(
              requestOptions: e.requestOptions,
              data: {
                'success': false,
                'message': 'No internet connection. Please check your network settings.',
              },
              statusCode: 503,
            ),
          );
        }
        
        // Handle 401 Unauthorized
        if (e.response?.statusCode == 401) {
          // Clear auth data and redirect to login
          _hiveRepository.clearAuthData();
          // We can't navigate here directly, but we can set a flag
          // that the app can check to redirect the user
          return handler.resolve(
            Response(
              requestOptions: e.requestOptions,
              data: {
                'success': false,
                'message': 'Session expired. Please login again.',
                'auth_error': true,
              },
              statusCode: 401,
            ),
          );
        }
        
        return handler.next(e);
      },
    ));
  }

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
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParams,
        options: Options(
          extra: {'requiresAuth': requiresAuth},
        ),
      );
      
      return _processResponse(response, fromJson, endpoint);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse.error('Failed to process request: $e');
    }
  }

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
      debugPrint('POST request to $endpoint with body: $body');
      final response = await _dio.post(
        endpoint,
        data: body,
        options: Options(
          extra: {'requiresAuth': requiresAuth},
        ),
      );
      
      debugPrint('POST response from $endpoint: ${response.data}');
      return _processResponse(response, fromJson,endpoint);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse.error('Failed to process request: $e');
    }
  }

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
      final response = await _dio.put(
        endpoint,
        data: body,
        options: Options(
          extra: {'requiresAuth': requiresAuth},
        ),
      );
      
      return _processResponse(response, fromJson,endpoint);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse.error('Failed to process request: $e');
    }
  }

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
      final response = await _dio.delete(
        endpoint,
        data: body,
        options: Options(
          extra: {'requiresAuth': requiresAuth},
        ),
      );
      
      return _processResponse(response, fromJson,endpoint);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse.error('Failed to process request: $e');
    }
  }

  ApiResponse<T> _processResponse<T>(
    Response<dynamic> response,
    T Function(dynamic) fromJson,
    String endpoint,
  ) {
    try {
      final body = response.data;
      
      // Debug: Print raw response data
      print('RAW API endpoint: $endpoint');
      debugPrint('RAW API RESPONSE: $body');
      
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        bool success = true;
        String message = 'Success';
        
        // Extract success and message if available
        if (body is Map<String, dynamic>) {
          success = body['success'] ?? true;
          message = body['message'] ?? 'Success';
        }
        
        // For direct data access (when T is Map<String, dynamic>)
        if (T == Map<String, dynamic>) {
          debugPrint('Direct data access mode');
          if (body is Map<String, dynamic>) {
            return ApiResponse<T>(
              success: success,
              message: message,
              data: body as T,
              statusCode: response.statusCode,
            );
          } else {
            debugPrint('Warning: Expected Map<String, dynamic> but got ${body.runtimeType}');
            return ApiResponse.error(
              'Invalid response format: expected Map<String, dynamic>',
              statusCode: response.statusCode,
            );
          }
        } else {
          // For transformed data
          try {
            debugPrint('Transforming data using fromJson');
            final transformedData = fromJson(body);
            debugPrint('TRANSFORMED DATA: $transformedData');
            
            return ApiResponse<T>(
              success: success,
              message: message,
              data: transformedData,
              statusCode: response.statusCode,
            );
          } catch (transformError) {
            debugPrint('Error transforming data: $transformError');
            return ApiResponse.error(
              'Failed to transform response data: $transformError',
              statusCode: response.statusCode,
            );
          }
        }
      } else {
        String message = 'Unknown error occurred';
        dynamic errors;
        
        if (body is Map<String, dynamic>) {
          message = body['message'] ?? message;
          errors = body['errors'];
        }
        
        return ApiResponse.error(
          message, 
          statusCode: response.statusCode,
          errors: errors,
        );
      }
    } catch (e) {
      print('Failed to parse response: $e');
      return ApiResponse.error(
        'Failed to parse response: $e',
        statusCode: response.statusCode,
      );
    }
  }

  ApiResponse<T> _handleDioError<T>(DioException e) {
    debugPrint('DioException: ${e.type} - ${e.message}');
    
    if (e.response != null) {
      // The server returned an error response
      final statusCode = e.response!.statusCode;
      final data = e.response!.data;
      
      debugPrint('Error response data: $data');
      
      String message = 'An error occurred';
      dynamic errors;
      
      if (data is Map<String, dynamic>) {
        message = data['message'] ?? message;
        errors = data['errors'];
        
        // Some APIs nest the error message
        if (data.containsKey('error') && data['error'] is Map<String, dynamic>) {
          final errorData = data['error'] as Map<String, dynamic>;
          if (errorData.containsKey('message')) {
            message = errorData['message'];
          }
        }
      } else if (data is String) {
        message = data;
      }
      
      return ApiResponse.error(
        message,
        statusCode: statusCode,
        errors: errors,
      );
    } else if (e.type == DioExceptionType.connectionTimeout) {
      return ApiResponse.error('Connection timeout. Please check your internet connection.');
    } else if (e.type == DioExceptionType.receiveTimeout) {
      return ApiResponse.error('Receive timeout. Server is taking too long to respond.');
    } else if (e.type == DioExceptionType.sendTimeout) {
      return ApiResponse.error('Send timeout. Please check your internet connection.');
    } else if (e.type == DioExceptionType.connectionError) {
      return ApiResponse.error('Connection error. Please check your internet connection.');
    } else {
      // Something happened in setting up or sending the request
      return ApiResponse.error('Connection error: ${e.message}');
    }
  }

  void close() {
    _dio.close();
  }
}
