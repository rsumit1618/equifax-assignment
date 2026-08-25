import 'package:fpdart/fpdart.dart';
import 'package:equifax_assignment/core/errors/failure.dart';
import 'package:equifax_assignment/features/auth/domain/entities/user_profile_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, bool>> login(String email, String password);
  Future<Either<Failure, bool>> register(UserProfileEntity profile);
  Future<Either<Failure, UserProfileEntity?>> getUserProfile();
  Future<Either<Failure, bool>> saveUserProfile(UserProfileEntity profile);
  Future<Either<Failure, bool>> logout();
  bool isLoggedIn();
}
