import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:equifax_assignment/features/auth/domain/entities/user_profile_entity.dart';

class LocalStorageService {
  static LocalStorageService? _instance;
  static SharedPreferences? _prefs;

  LocalStorageService._internal();

  static LocalStorageService get instance {
    _instance ??= LocalStorageService._internal();
    return _instance!;
  }

  static Future<LocalStorageService> init() async {
    _instance ??= LocalStorageService._internal();
    _prefs ??= await SharedPreferences.getInstance();
    return _instance!;
  }

  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyUsersMap = 'registered_users_map';
  static const String _keyActiveUserId = 'active_user_id';

  bool isLoggedIn() => _prefs?.getBool(_keyIsLoggedIn) ?? false;

  Future<bool> setLoggedIn(bool value) async {
    if (_prefs == null) return false;
    return await _prefs!.setBool(_keyIsLoggedIn, value);
  }

  Map<String, dynamic> _getUsersMap() {
    final str = _prefs?.getString(_keyUsersMap);
    if (str == null || str.isEmpty) return {};
    try {
      return jsonDecode(str) as Map<String, dynamic>;
    } catch (_) {
      return {};
    }
  }

  Future<bool> saveUserProfile(UserProfileEntity profile) async {
    if (_prefs == null) return false;
    final map = _getUsersMap();
    final jsonStr = jsonEncode(profile.toJson());
    final keyId = profile.loginId.trim().toLowerCase();
    final keyEmail = profile.email.trim().toLowerCase();

    if (keyId.isNotEmpty) map[keyId] = jsonStr;
    if (keyEmail.isNotEmpty) map[keyEmail] = jsonStr;

    await _prefs!.setString(_keyUsersMap, jsonEncode(map));
    await _prefs!.setString(_keyActiveUserId, keyId.isNotEmpty ? keyId : keyEmail);
    return await _prefs!.setBool(_keyIsLoggedIn, true);
  }

  UserProfileEntity? getUserProfile([String? identity]) {
    final map = _getUsersMap();
    String? targetId = identity?.trim().toLowerCase();
    targetId ??= _prefs?.getString(_keyActiveUserId);
    if (targetId == null || targetId.isEmpty) return null;

    final jsonStr = map[targetId] as String?;
    if (jsonStr == null || jsonStr.isEmpty) return null;
    try {
      return UserProfileEntity.fromJson(jsonDecode(jsonStr));
    } catch (_) {
      return null;
    }
  }

  UserProfileEntity? findUserByIdentity(String identity) {
    final map = _getUsersMap();
    final query = identity.trim().toLowerCase();
    if (query.isEmpty) return null;

    if (map.containsKey(query)) {
      final jsonStr = map[query] as String?;
      if (jsonStr != null && jsonStr.isNotEmpty) {
        return UserProfileEntity.fromJson(jsonDecode(jsonStr));
      }
    }
    for (final val in map.values) {
      if (val is String && val.isNotEmpty) {
        try {
          final p = UserProfileEntity.fromJson(jsonDecode(val));
          if (p.loginId.trim().toLowerCase() == query ||
              p.email.trim().toLowerCase() == query ||
              (query.isNotEmpty && p.primaryPhone.replaceAll(' ', '').endsWith(query))) {
            return p;
          }
        } catch (_) {}
      }
    }
    return null;
  }

  Future<bool> setActiveUser(String identity) async {
    if (_prefs == null) return false;
    await _prefs!.setString(_keyActiveUserId, identity.trim().toLowerCase());
    return await _prefs!.setBool(_keyIsLoggedIn, true);
  }

  Future<bool> clearSession() async {
    if (_prefs == null) return false;
    await _prefs!.remove(_keyActiveUserId);
    return await _prefs!.setBool(_keyIsLoggedIn, false);
  }
}
