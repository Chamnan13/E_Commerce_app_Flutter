import 'dart:convert';
import 'package:e_commerce_app/model/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserService {
  static const _userKey = 'user_profile';

  static Future<void> saveUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonUser = jsonEncode(user.toJson());
    await prefs.setString(_userKey, jsonUser);
  }

  static Future<UserModel?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonUser = prefs.getString(_userKey);
    if (jsonUser == null) return null;

    try {
      final Map<String, dynamic> decoded = jsonDecode(jsonUser);
      return UserModel.fromJson(decoded);
    } catch (e) {
      print('Failed to decode user: $e');
      return null;
    }
  }

  static Future<void> clearUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
  }
}
