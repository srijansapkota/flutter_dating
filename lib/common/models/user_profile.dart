import 'package:datingappflutter/common/utils/calculate_age.dart';

class UserProfile {
  const UserProfile({
    required this.id,
    required this.fullName,
    required this.username,
    required this.gender,
    required this.age,
    required this.bio,
    required this.avatarUrl,
    required this.createdAt,
    this.birthdate,
  });

  static const ownColumns =
      'id, full_name, username, gender, birthdate, bio, avatar_url, created_at';

  final String id;
  final String fullName;
  final String username;
  final String gender;
  final int age;
  final String? birthdate;
  final String bio;
  final String? avatarUrl;
  final String createdAt;

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    final birthdate = json['birthdate'] as String?;
    return UserProfile(
      id: json['id'],
      fullName: json['full_name'],
      username: json['username'],
      gender: json['gender'],
      age: json['age'] as int? ?? calculateAge(birthdate!),
      birthdate: birthdate,
      bio: json['bio'] as String? ?? '',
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
