import '../entities/user_profile.dart';

abstract interface class AuthRepository {
  Future<UserProfile> signIn({
    required String email,
    required String password,
  });

  Future<UserProfile> signUp({
    required String name,
    required String email,
    required String password,
  });

  Future<UserProfile> continueAsGuest();

  Future<void> signOut();
}
