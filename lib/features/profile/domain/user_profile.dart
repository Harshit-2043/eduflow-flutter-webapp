class UserProfile {
  final String name;
  final String email;
  final String bio;
  final String imageUrl;

  const UserProfile({
    required this.name,
    required this.email,
    required this.bio,
    required this.imageUrl,
  });

  factory UserProfile.initial() {
    return const UserProfile(
      name: 'Alex Morgan',
      email: 'alex.morgan@eduflow.dev',
      bio:
          'Product-focused learner exploring mobile engineering, design systems, and AI-powered education.',
      imageUrl:
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=900&q=80',
    );
  }

  UserProfile copyWith({
    String? name,
    String? email,
    String? bio,
    String? imageUrl,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      bio: bio ?? this.bio,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'email': email, 'bio': bio, 'imageUrl': imageUrl};
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      name: json['name'] as String? ?? 'Alex Morgan',
      email: json['email'] as String? ?? 'alex.morgan@eduflow.dev',
      bio: json['bio'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
    );
  }

  String get initials {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((e) => e.isNotEmpty)
        .toList();
    if (parts.isEmpty) {
      return 'A';
    }
    if (parts.length == 1) {
      return parts.first.substring(0, 1).toUpperCase();
    }
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
        .toUpperCase();
  }
}
