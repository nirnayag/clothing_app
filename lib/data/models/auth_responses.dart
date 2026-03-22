import 'user_model.dart';

/// Base class for all auth-related API responses
class BaseAuthResponse {
  final bool success;
  final String message;

  BaseAuthResponse({
    required this.success,
    required this.message,
  });

  factory BaseAuthResponse.fromJson(Map<String, dynamic> json) {
    return BaseAuthResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
    };
  }
}

/// Response for the register endpoint
/// POST /api/v1/auth/register
class RegisterResponse extends BaseAuthResponse {
  final String token;
  final User user;

  RegisterResponse({
    required bool success,
    required String message,
    required this.token,
    required this.user,
  }) : super(success: success, message: message);

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      token: json['token'] ?? '',
      user: json['user'] != null ? User.fromJson(json['user']) : User.empty(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'token': token,
      'user': user.toJson(),
    };
  }
}

/// Response for the login endpoint
/// POST /api/v1/auth/login
class LoginResponse extends BaseAuthResponse {
  final String token;
  final User user;

  LoginResponse({
    required bool success,
    required String message,
    required this.token,
    required this.user,
  }) : super(success: success, message: message);

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      token: json['token'] ?? '',
      user: json['user'] != null ? User.fromJson(json['user']) : User.empty(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'token': token,
      'user': user.toJson(),
    };
  }
}

/// Response for the send OTP endpoint
/// POST /api/v1/auth/send-otp
class SendOtpResponse extends BaseAuthResponse {
  SendOtpResponse({
    required bool success,
    required String message,
  }) : super(success: success, message: message);

  factory SendOtpResponse.fromJson(Map<String, dynamic> json) {
    return SendOtpResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
    );
  }
}

/// Response for the verify OTP endpoint when user is new
/// POST /api/v1/auth/verify-otp
class VerifyOtpNewUserResponse extends BaseAuthResponse {
  final bool isNewUser;

  VerifyOtpNewUserResponse({
    required bool success,
    required String message,
    required this.isNewUser,
  }) : super(success: success, message: message);

  factory VerifyOtpNewUserResponse.fromJson(Map<String, dynamic> json) {
    return VerifyOtpNewUserResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      isNewUser: json['isNewUser'] ?? true,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'isNewUser': isNewUser,
    };
  }
}

/// Response for the verify OTP endpoint when user exists
/// POST /api/v1/auth/verify-otp
class VerifyOtpExistingUserResponse extends BaseAuthResponse {
  final bool isNewUser;
  final String token;
  final User user;

  VerifyOtpExistingUserResponse({
    required bool success,
    required String message,
    required this.isNewUser,
    required this.token,
    required this.user,
  }) : super(success: success, message: message);

  factory VerifyOtpExistingUserResponse.fromJson(Map<String, dynamic> json) {
    return VerifyOtpExistingUserResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      isNewUser: json['isNewUser'] ?? false,
      token: json['token'] ?? '',
      user: json['user'] != null ? User.fromJson(json['user']) : User.empty(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'isNewUser': isNewUser,
      'token': token,
      'user': user.toJson(),
    };
  }
}

/// Response for the get profile endpoint
/// GET /api/v1/auth/profile
class GetProfileResponse extends BaseAuthResponse {
  final User data;

  GetProfileResponse({
    required bool success,
    required String message,
    required this.data,
  }) : super(success: success, message: message);

  factory GetProfileResponse.fromJson(Map<String, dynamic> json) {
    return GetProfileResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? User.fromJson(json['data']) : User.empty(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'data': data.toJson(),
    };
  }
}

/// Response for the update profile endpoint
/// PUT /api/v1/auth/profile
class UpdateProfileResponse extends BaseAuthResponse {
  final User data;

  UpdateProfileResponse({
    required bool success,
    required String message,
    required this.data,
  }) : super(success: success, message: message);

  factory UpdateProfileResponse.fromJson(Map<String, dynamic> json) {
    return UpdateProfileResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? User.fromJson(json['data']) : User.empty(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'data': data.toJson(),
    };
  }
}

/// Response for the logout endpoint
/// POST /api/v1/auth/logout
class LogoutResponse extends BaseAuthResponse {
  LogoutResponse({
    required bool success,
    required String message,
  }) : super(success: success, message: message);

  factory LogoutResponse.fromJson(Map<String, dynamic> json) {
    return LogoutResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
    );
  }
}
