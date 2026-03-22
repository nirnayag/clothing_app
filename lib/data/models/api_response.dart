class ApiResponse<T> {
  final bool success;
  final String message;
  final T? data;
  final int? statusCode;
  final Map<String, dynamic>? meta;
  final Map<String, dynamic>? errors;

  ApiResponse({
    required this.success,
    required this.message,
    this.data,
    this.statusCode,
    this.meta,
    this.errors,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json, T Function(dynamic) fromJsonT) {
    // Handle different API response formats
    try {
      // For debugging
      print('ApiResponse.fromJson called with: $json');
      
      // Standard format with success, message, data
      if (json.containsKey('success')) {
        dynamic responseData = json['data'];
        T? parsedData;
        
        if (responseData != null) {
          try {
            parsedData = fromJsonT(responseData);
          } catch (e) {
            print('Error parsing data in success format: $e');
            // We can't safely assign responseData to parsedData if types don't match
            // Just leave parsedData as null and log the error
            print('Could not convert response data to required type $T');
          }
        }
        
        return ApiResponse<T>(
          success: json['success'] ?? false,
          message: json['message'] ?? '',
          statusCode: json['statusCode'],
          data: parsedData,
          meta: json['meta'] != null ? Map<String, dynamic>.from(json['meta']) : null,
          errors: json['errors'] != null ? 
            (json['errors'] is Map ? Map<String, dynamic>.from(json['errors']) : {'error': json['errors']}) : 
            null,
        );
      } 
      // Format with status, message, data
      else if (json.containsKey('status')) {
        final bool isSuccess = json['status'] == 'success' || json['status'] == true;
        dynamic responseData = json['data'];
        T? parsedData;
        
        if (responseData != null) {
          try {
            parsedData = fromJsonT(responseData);
          } catch (e) {
            print('Error parsing data in status format: $e');
            // We can't safely assign responseData to parsedData if types don't match
            // Just leave parsedData as null and log the error
            print('Could not convert response data to required type $T');
          }
        }
        
        return ApiResponse<T>(
          success: isSuccess,
          message: json['message'] ?? '',
          statusCode: json['code'],
          data: parsedData,
          meta: json['meta'] != null ? Map<String, dynamic>.from(json['meta']) : null,
          errors: json['errors'] != null ? 
            (json['errors'] is Map ? Map<String, dynamic>.from(json['errors']) : {'error': json['errors']}) : 
            null,
        );
      }
      // Simple response with just data
      else if (json.containsKey('data')) {
        dynamic responseData = json['data'];
        T? parsedData;
        
        try {
          parsedData = fromJsonT(responseData);
        } catch (e) {
          print('Error parsing data in simple format: $e');
          // We can't safely assign responseData to parsedData if types don't match
          // Just leave parsedData as null and log the error
          print('Could not convert response data to required type $T');
        }
        
        return ApiResponse<T>(
          success: true,
          message: 'Success',
          data: parsedData,
        );
      }
      // Direct response object
      else {
        T? parsedData;
        
        try {
          parsedData = fromJsonT(json);
        } catch (e) {
          print('Error parsing direct response: $e');
          // We can't safely assign json to parsedData if types don't match
          // Just leave parsedData as null and log the error
          print('Could not convert response to required type $T');
        }
        
        return ApiResponse<T>(
          success: true,
          message: 'Success',
          data: parsedData,
        );
      }
    } catch (e) {
      print('Error in ApiResponse.fromJson: $e');
      return ApiResponse.error('Failed to parse response: $e');
    }
  }

  factory ApiResponse.error(String message, {int? statusCode, Map<String, dynamic>? errors}) {
    return ApiResponse<T>(
      success: false,
      message: message,
      statusCode: statusCode,
      errors: errors,
    );
  }
  
  @override
  String toString() {
    return 'ApiResponse{success: $success, message: $message, statusCode: $statusCode, data: $data, meta: $meta, errors: $errors}';
  }
}
