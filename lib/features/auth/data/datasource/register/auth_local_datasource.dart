import 'dart:convert';
import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:talas_jarnama/features/auth/domain/entities/register/register_entity.dart';

abstract class AuthLocalDataSource {
  Future<void> savePhone(String phone);
  Future<String?> getPhone();

  Future<void> saveRegister(RegisterEntity entity);
  Future<RegisterEntity?> getRegister();

  Future<void> saveToken(String token);
  Future<String?> getToken();

  Future<void> saveRefreshToken(String refreshToken);
  Future<String?> getRefreshToken();

  Future<void> clearToken();
  Future<void> clearRegisterData();
  Future<void> clear();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  static const _phoneKey = 'phone';
  static const _registerKey = 'register_data';
  static const _tokenKey = 'auth_token';
  static const _refreshTokenKey = 'refresh_token';

  @override
  Future<void> savePhone(String phone) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_phoneKey, phone);
  }

  @override
  Future<String?> getPhone() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_phoneKey);
  }

  @override
  Future<void> saveRegister(RegisterEntity entity) async {
    final prefs = await SharedPreferences.getInstance();

    final json = jsonEncode({
      'phone': entity.phone,
      'password': entity.password,
      'firstName': entity.firstName,
      'lastName': entity.lastName,
    });

    await prefs.setString(_registerKey, json);
  }

  @override
  Future<RegisterEntity?> getRegister() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_registerKey);

    if (jsonString == null) return null;

    final map = jsonDecode(jsonString);

    return RegisterEntity(
      phone: map['phone'],
      password: map['password'],
      firstName: map['firstName'],
      lastName: map['lastName'],
    );
  }

  @override
  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    log("Saving token: $token");
    await prefs.setString(_tokenKey, token);
  }

  @override
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  @override
  Future<void> saveRefreshToken(String refreshToken) async {
    final prefs = await SharedPreferences.getInstance();
    log("Saving refresh token: $refreshToken");
    await prefs.setString(_refreshTokenKey, refreshToken);
  }

  @override
  Future<String?> getRefreshToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_refreshTokenKey);
  }

  @override
  Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_refreshTokenKey);
  }

  @override
  Future<void> clearRegisterData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_phoneKey);
    await prefs.remove(_registerKey);
  }

  @override
  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_phoneKey);
    await prefs.remove(_registerKey);
    await prefs.remove(_tokenKey);
    await prefs.remove(_refreshTokenKey);
  }
}
