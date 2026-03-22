import 'user_model.dart';

// TODO: Uncomment when Hive adapters are generated
// import 'package:hive/hive.dart';
// part 'auth_model.g.dart';

// @HiveType(typeId: 1)
class AuthResponse {
  // @HiveField(0)
  final String token;
  
  // @HiveField(1)
  final bool isNewUser;
  
  // @HiveField(2)
  final User user;

  AuthResponse({
    required this.token,
    required this.isNewUser,
    required this.user,
  });

  factory AuthResponse.fromJson(dynamic jsonData) {
    // Debug the incoming data
    print('AuthResponse.fromJson received: $jsonData');
    
    if (jsonData is! Map<String, dynamic>) {
      print('AuthResponse.fromJson: jsonData is not a Map<String, dynamic>');
      return AuthResponse(
        token: '',
        isNewUser: false,
        user: User.empty(),
      );
    }
    
    // Direct extraction based on the observed API response format
    // {success: true, isNewUser: false, token: eyJ..., user: {...}, message: Login successful}
    final Map<String, dynamic> data = jsonData;
    
    // Extract token
    final String token = data['token']?.toString() ?? '';
    
    // Extract isNewUser
    final bool isNewUser = data['isNewUser'] == true;
    
    // Extract user
    User user = User.empty();
    if (data['user'] != null && data['user'] is Map<String, dynamic>) {
      user = User.fromJson(data['user']);
    }
    
    print('AuthResponse.fromJson parsed: token=$token, isNewUser=$isNewUser, user=$user');
    
    return AuthResponse(
      token: token,
      isNewUser: isNewUser,
      user: user,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'isNewUser': isNewUser,
      'user': user.toJson(),
    };
  }
  
  @override
  String toString() {
    return 'AuthResponse{token: $token, isNewUser: $isNewUser, user: $user}';
  }
}

class OtpRequest {
  final String phone;

  OtpRequest({required this.phone});

  Map<String, dynamic> toJson() {
    return {
      'phone': phone,
    };
  }
}

class OtpVerifyRequest {
  final String phone;
  final String otp;

  OtpVerifyRequest({
    required this.phone,
    required this.otp,
  });

  Map<String, dynamic> toJson() {
    return {
      'phone': phone,
      'otp': otp,
    };
  }
}

class RegisterRequest {
  final String name;
  final String email;
  final String password;
  final String phone;

  RegisterRequest({
    required this.name,
    required this.email,
    required this.password,
    required this.phone,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'phone': phone,
    };
  }
}
