import 'package:datingappflutter/common/models/user_profile.dart';
import 'package:datingappflutter/common/utils/calculate_age.dart';
import 'package:flutter/material.dart';

class PotentialMatchCard extends StatelessWidget {
  const PotentialMatchCard({super.key, required this.profile});

  final UserProfile profile;

  @override
  Widget build(BuildContext context) {
    const avatarPlaceholder = ColoredBox(
      color: Color(0xFFEEEEEE),
      child: Center(child: Icon(Icons.person, size: 100, color: Colors.grey)),
    );
    final avatarUrl = profile.avatarUrl;

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 6,
      child: Stack(
        fit: StackFit.expand,
        children: [
          avatarUrl != null && avatarUrl.isNotEmpty
              ? Image.network(
                  avatarUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      avatarPlaceholder,
                )
              : avatarPlaceholder,
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black87],
              ),
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${profile.fullName}, ${calculateAge(profile.birthdate)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '@${profile.username}',
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
                if (profile.bio.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    profile.bio,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
