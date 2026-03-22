import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_model.dart';
import '../models/auth_model.dart';

class HiveRepository {
  static const String _userKey = 'current_user';
  static const String _tokenKey = 'auth_token';
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _isNewUserKey = 'is_new_user';

  // Initialize repository
  static Future<void> init() async {
    // Initialize SharedPreferences
    await SharedPreferences.getInstance();
  }

  // User methods
  Future<void> saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, jsonEncode(user.toJson()));
  }

  Future<User?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_userKey);

    if (userJson != null) {
      try {
        return User.fromJson(jsonDecode(userJson));
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  Future<void> deleteUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
  }

  // Auth methods
  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
    // Debug log
    debugPrint(
      'Token saved: ${token.isNotEmpty ? "[Token available]" : "[Empty token]"}',
    );
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(_tokenKey);
    debugPrint(
      'Token retrieved: ${token != null && token.isNotEmpty ? "[Token available]" : "[No token found]"}',
    );
    return token;
  }

  Future<void> deleteToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  Future<void> setLoggedIn(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, value);
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  Future<void> setIsNewUser(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isNewUserKey, value);
  }

  Future<bool> isNewUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isNewUserKey) ?? false;
  }

  // Save auth response
  Future<void> saveAuthResponse(AuthResponse authResponse) async {
    debugPrint(" authResponse this i get $authResponse");
    debugPrint(
      'Saving auth response - Token: ${authResponse.token.isNotEmpty ? "[Token available]" : "[Empty token]"}',
    );
    debugPrint(
      'Saving auth response - User: ${authResponse.user.name}, isNewUser: ${authResponse.isNewUser}',
    );

    await saveToken(authResponse.token);
    await saveUser(authResponse.user);
    await setLoggedIn(true);
    await setIsNewUser(authResponse.isNewUser);
  }

  // Clear all auth data
  Future<void> clearAuthData() async {
    await deleteToken();
    await deleteUser();
    await setLoggedIn(false);
  }
}
