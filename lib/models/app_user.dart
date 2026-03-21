class AppUser {
  final String uid;
  final String email;
  final String role; // 'user' or 'admin'
  final List<String> favorites;

  AppUser({
    required this.uid,
    required this.email,
    this.role = 'user',
    this.favorites = const [],
  });

  bool get isAdmin => role == 'admin';

  factory AppUser.fromMap(Map<String, dynamic> data, String uid) {
    return AppUser(
      uid: uid,
      email: data['email'] ?? '',
      role: data['role'] ?? 'user',
      favorites: List<String>.from(data['favorites'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'role': role,
      'favorites': favorites,
    };
  }
}
