import 'package:fpdart/fpdart.dart';
import 'package:equifax_assignment/core/errors/failure.dart';
import 'package:equifax_assignment/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:equifax_assignment/features/auth/domain/entities/user_profile_entity.dart';
import 'package:equifax_assignment/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  static AuthRepositoryImpl? _instance;
  final AuthLocalDataSource _localDataSource;

  AuthRepositoryImpl._internal(this._localDataSource);

  static AuthRepositoryImpl get instance {
    _instance ??= AuthRepositoryImpl._internal(AuthLocalDataSource.instance);
    return _instance!;
  }

  factory AuthRepositoryImpl([AuthLocalDataSource? localDataSource]) {
    if (localDataSource != null) {
      return AuthRepositoryImpl._internal(localDataSource);
    }
    return instance;
  }

  @override
  Future<Either<Failure, bool>> login(String email, String password) async {
    try {
      final savedProfile = _localDataSource.getProfile();
      if (savedProfile == null || savedProfile.loginId.isEmpty) {
        return const Left(Failure('No registered account found in storage. Please register first.'));
      }
      final success = await _localDataSource.login(email, password);
      if (success) {
        return const Right(true);
      }
      return const Left(Failure('Invalid User ID / Email or Password.'));
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> register(UserProfileEntity profile) async {
    try {
      final success = await _localDataSource.saveProfile(profile);
      return Right(success);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserProfileEntity?>> getUserProfile() async {
    try {
      final profile = _localDataSource.getProfile();
      return Right(profile);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> saveUserProfile(UserProfileEntity profile) async {
    try {
      final success = await _localDataSource.saveProfile(profile);
      return Right(success);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> logout() async {
    try {
      final success = await _localDataSource.logout();
      return Right(success);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  bool isLoggedIn() {
    return _localDataSource.isLoggedIn();
  }
}
