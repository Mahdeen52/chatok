import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/mock_auth_repository.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => const MockAuthRepository(),
);

final sessionProvider = NotifierProvider<SessionController, SessionState>(
  SessionController.new,
);

class SessionState {
  const SessionState({
    this.user,
    this.busy = false,
    this.onboardingComplete = false,
  });

  final UserProfile? user;
  final bool busy;
  final bool onboardingComplete;

  bool get isAuthenticated => user != null;

  SessionState copyWith({
    UserProfile? user,
    bool? busy,
    bool? onboardingComplete,
  }) {
    return SessionState(
      user: user ?? this.user,
      busy: busy ?? this.busy,
      onboardingComplete: onboardingComplete ?? this.onboardingComplete,
    );
  }
}

class SessionController extends Notifier<SessionState> {
  @override
  SessionState build() => const SessionState();

  void completeOnboarding() {
    state = state.copyWith(onboardingComplete: true);
  }

  Future<void> signIn({required String email, required String password}) async {
    state = state.copyWith(busy: true);
    final user = await ref
        .read(authRepositoryProvider)
        .signIn(email: email, password: password);
    state = SessionState(
      user: user,
      busy: false,
      onboardingComplete: true,
    );
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    state = state.copyWith(busy: true);
    final user = await ref
        .read(authRepositoryProvider)
        .signUp(name: name, email: email, password: password);
    state = SessionState(
      user: user,
      busy: false,
      onboardingComplete: true,
    );
  }

  Future<void> continueAsGuest() async {
    state = state.copyWith(busy: true);
    final user = await ref.read(authRepositoryProvider).continueAsGuest();
    state = SessionState(
      user: user,
      busy: false,
      onboardingComplete: true,
    );
  }

  Future<void> signOut() async {
    await ref.read(authRepositoryProvider).signOut();
    state = const SessionState(onboardingComplete: true);
  }
}
