import 'package:datingappflutter/common/models/user_profile.dart';
import 'package:flutter/material.dart';

class MatchFoundDialog extends StatelessWidget {
  const MatchFoundDialog({
    super.key,
    required this.matchedUser,
    required this.onContinue,
  });

  final UserProfile matchedUser;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("It's a Match!"),
      content: Text('You and ${matchedUser.fullName} liked each other.'),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            onContinue();
          },
          child: const Text('Continue'),
        ),
      ],
    );
  }
}
