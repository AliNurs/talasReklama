import 'dart:convert';
import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:talas_jarnama/features/auth/domain/entities/register_entity.dart';

abstract class AuthLocalDataSource {
  Future<void> savePhone(String phone);
  Future<String?> getPhone();

  Future<void> saveRegister(RegisterEntity entity);
  Future<RegisterEntity?> getRegister();

  Future<void> clear();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  static const _phoneKey = 'phone';
  static const _registerKey = 'register_data';

  @override
  Future<void> savePhone(String phone) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_phoneKey, phone);
    log('Phone saved: $phone');
  }

  @override
  Future<String?> getPhone() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString(_phoneKey);
  }

  // 🔐 REGISTER сактоо
  @override
  Future<void> saveRegister(RegisterEntity entity) async {
    final prefs = await SharedPreferences.getInstance();
    log('RegisterEntity saved: $entity');

    final json = jsonEncode({
      'phone': entity.phone,
      'password': entity.password,
      'firstName': entity.firstName,
      'lastName': entity.lastName,
    });

    await prefs.setString(_registerKey, json);
  }

  // 📦 REGISTER алуу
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
  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_phoneKey);
    await prefs.remove(_registerKey);
  }
}
