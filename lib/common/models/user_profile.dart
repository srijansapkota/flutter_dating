class UserProfile {
  const UserProfile({
    required this.id,
    required this.fullName,
    required this.username,
    required this.gender,
    required this.birthdate,
    required this.bio,
    required this.avatarUrl,
    required this.createdAt,
  });

  static const columns =
      'id, full_name, username, gender, birthdate, bio, avatar_url, created_at';

  final String id;
  final String fullName;
  final String username;
  final String gender;
  final String birthdate;
  final String bio;
  final String? avatarUrl;
  final String createdAt;

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'],
      fullName: json['full_name'],
      username: json['username'],
      gender: json['gender'],
      birthdate: json['birthdate'],
      bio: json['bio'],
      avatarUrl: json['avatar_url'],
      createdAt: json['created_at'],
    );
  }

  static List<UserProfile> fromJsonList(List<dynamic> rows) {
    return rows
        .map((row) => UserProfile.fromJson(row as Map<String, dynamic>))
        .toList();
  }
}
