import '../data/models/api_response.dart';

abstract class ApiServiceInterface {
  Future<ApiResponse<T>> get<T>(
    String endpoint, {
    Map<String, dynamic>? queryParams,
    bool requiresAuth = true,
    required T Function(dynamic) fromJson,
  });

  Future<ApiResponse<T>> post<T>(
    String endpoint, {
    dynamic body,
    bool requiresAuth = true,
    required T Function(dynamic) fromJson,
  });

  Future<ApiResponse<T>> put<T>(
    String endpoint, {
    dynamic body,
    bool requiresAuth = true,
    required T Function(dynamic) fromJson,
  });

  Future<ApiResponse<T>> delete<T>(
    String endpoint, {
    dynamic body,
    bool requiresAuth = true,
    required T Function(dynamic) fromJson,
  });
}
