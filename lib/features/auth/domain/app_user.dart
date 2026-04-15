class AppUser {
  final String uid;
  final String email;
  final String displayName;
  final String role;

  const AppUser({
    required this.uid,
    required this.email,
    required this.displayName,
    this.role = 'Learner',
  });

  factory AppUser.fromMap(Map<String, dynamic> data, String uid) {
    return AppUser(
      uid: uid,
      email: data['email'] ?? '',
      displayName: data['displayName'] ?? '',
      role: data['role'] ?? 'Learner',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'displayName': displayName,
      'role': role,
    };
  }
}
