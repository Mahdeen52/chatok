import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/auth_repository.dart';

/// Frontend-only prototype repository. No credentials leave the device and
/// no account is actually created — the UI flow is fully demonstrable.
class MockAuthRepository implements AuthRepository {
  const MockAuthRepository();

  Future<void> _wait([int milliseconds = 700]) {
    return Future<void>.delayed(Duration(milliseconds: milliseconds));
  }

  String _nameFromEmail(String email) {
    final localPart = email.split('@').first;
    if (localPart.toLowerCase() == 'demo') return 'Rahim Uddin';
    final cleaned = localPart.replaceAll(RegExp(r'[._\-]+'), ' ').trim();
    if (cleaned.isEmpty) return 'Farmer';
    return cleaned
        .split(' ')
        .where((word) => word.isNotEmpty)
        .map((word) => word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }

  @override
  Future<UserProfile> signIn({
    required String email,
    required String password,
  }) async {
    await _wait();
    return UserProfile(
      id: 'user-${email.toLowerCase().hashCode}',
      name: _nameFromEmail(email),
      email: email.trim(),
    );
  }

  @override
  Future<UserProfile> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    await _wait(900);
    return UserProfile(
      id: 'user-${email.toLowerCase().hashCode}',
      name: name.trim(),
      email: email.trim(),
    );
  }

  @override
  Future<UserProfile> continueAsGuest() async {
    await _wait(350);
    return const UserProfile(id: 'guest', name: '', isGuest: true);
  }

  @override
  Future<void> signOut() async {
    await _wait(200);
  }
}
