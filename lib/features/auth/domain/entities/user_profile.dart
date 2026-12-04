class UserProfile {
  const UserProfile({
    required this.id,
    required this.name,
    this.email = '',
    this.isGuest = false,
  });

  final String id;
  final String name;
  final String email;
  final bool isGuest;

  String displayName(String guestLabel) =>
      (isGuest || name.trim().isEmpty) ? guestLabel : name;

  UserProfile copyWith({String? name, String? email}) {
    return UserProfile(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      isGuest: isGuest,
    );
  }
}
