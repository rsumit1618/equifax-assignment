import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:equifax_assignment/core/storage/local_storage_service.dart';
import 'package:equifax_assignment/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:equifax_assignment/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:equifax_assignment/features/auth/domain/entities/user_profile_entity.dart';
import 'package:equifax_assignment/features/auth/domain/repositories/auth_repository.dart';
import 'package:equifax_assignment/features/auth/presentation/controllers/login_form_controller.dart';
import 'package:equifax_assignment/features/auth/presentation/controllers/registration_controller.dart';

final localStorageServiceProvider = Provider<LocalStorageService>((ref) {
  return LocalStorageService.instance;
});

final authLocalDataSourceProvider = Provider<AuthLocalDataSource>((ref) {
  final storage = ref.watch(localStorageServiceProvider);
  return AuthLocalDataSource(storage);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final localDataSource = ref.watch(authLocalDataSourceProvider);
  return AuthRepositoryImpl(localDataSource);
});

class AuthState {
  final bool isLoggedIn;
  final bool isLoading;
  final UserProfileEntity? userProfile;
  final String? errorMessage;

  const AuthState({
    required this.isLoggedIn,
    this.isLoading = false,
    this.userProfile,
    this.errorMessage,
  });

  AuthState copyWith({
    bool? isLoggedIn,
    bool? isLoading,
    UserProfileEntity? userProfile,
    String? errorMessage,
  }) {
    return AuthState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      isLoading: isLoading ?? this.isLoading,
      userProfile: userProfile ?? this.userProfile,
      errorMessage: errorMessage,
    );
  }
}

class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() {
    final repo = ref.read(authRepositoryProvider);
    final loggedIn = repo.isLoggedIn();
    UserProfileEntity? profile;
    if (loggedIn) {
      repo.getUserProfile().then((result) {
        result.fold((_) {}, (p) {
          state = state.copyWith(userProfile: p);
        });
      });
    }
    return AuthState(
      isLoggedIn: loggedIn,
      userProfile: profile,
    );
  }

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.login(email, password);
    return result.fold(
      (failure) {
        state = state.copyWith(isLoading: false, errorMessage: failure.message);
        return false;
      },
      (success) async {
        final profileResult = await repo.getUserProfile();
        UserProfileEntity? prof;
        profileResult.fold((_) {}, (p) => prof = p);
        state = state.copyWith(
          isLoading: false,
          isLoggedIn: true,
          userProfile: prof,
        );
        return true;
      },
    );
  }

  Future<bool> updateUserProfile(UserProfileEntity profile) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.saveUserProfile(profile);
    return result.fold(
      (failure) {
        state = state.copyWith(isLoading: false, errorMessage: failure.message);
        return false;
      },
      (success) {
        state = state.copyWith(
          isLoading: false,
          userProfile: profile,
          isLoggedIn: true,
        );
        return true;
      },
    );
  }

  Future<void> logout() async {
    state = state.copyWith(isLoading: true);
    final repo = ref.read(authRepositoryProvider);
    await repo.logout();
    ref.read(loginFormControllerProvider.notifier).reset();
    ref.read(registrationControllerProvider.notifier).resetRegistration();
    state = const AuthState(isLoggedIn: false);
  }
}

final authControllerProvider = NotifierProvider<AuthController, AuthState>(AuthController.new);
