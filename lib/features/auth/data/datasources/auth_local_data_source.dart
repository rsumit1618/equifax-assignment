import 'package:equifax_assignment/core/storage/local_storage_service.dart';
import 'package:equifax_assignment/features/auth/domain/entities/user_profile_entity.dart';

class AuthLocalDataSource {
  static AuthLocalDataSource? _instance;
  final LocalStorageService _storageService;

  AuthLocalDataSource._internal(this._storageService);

  static AuthLocalDataSource get instance {
    _instance ??= AuthLocalDataSource._internal(LocalStorageService.instance);
    return _instance!;
  }

  factory AuthLocalDataSource([LocalStorageService? storageService]) {
    if (storageService != null) {
      return AuthLocalDataSource._internal(storageService);
    }
    return instance;
  }

  Future<bool> login(String identity, String password) async {
    final matchedProfile = _storageService.findUserByIdentity(identity);
    if (matchedProfile == null || matchedProfile.password.isEmpty) {
      return false;
    }
    final inputPass = password.trim();
    if (matchedProfile.password.trim() == inputPass) {
      return await _storageService.setActiveUser(matchedProfile.loginId);
    }
    return false;
  }

  Future<bool> saveProfile(UserProfileEntity profile) async {
    return await _storageService.saveUserProfile(profile);
  }

  UserProfileEntity? getProfile() => _storageService.getUserProfile();
  bool isLoggedIn() => _storageService.isLoggedIn();
  Future<bool> logout() async => await _storageService.clearSession();
}
