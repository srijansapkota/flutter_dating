import 'package:datingappflutter/common/models/user_profile.dart';
import 'package:datingappflutter/core/theme/app_theme.dart';
import 'package:datingappflutter/features/discover/providers/discover_provider.dart';
import 'package:datingappflutter/features/discover/widgets/circle_action_button.dart';
import 'package:datingappflutter/features/discover/widgets/match_found_dialog.dart';
import 'package:datingappflutter/features/discover/widgets/potential_match_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LikeOrPassView extends ConsumerWidget {
  const LikeOrPassView({super.key, required this.profile});

  final UserProfile profile;

  Future<void> _likeCurrentProfile(BuildContext context, WidgetRef ref) async {
    final discoverNotifier = ref.read(discoverProvider.notifier);
    final liked = await discoverNotifier.likeCurrentProfile();
    if (!context.mounted) return;

    if (!liked) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Couldn't send your like. Try again.")),
      );
      return;
    }

    final matchedUser = ref.read(discoverProvider).value?.matchedUser;
    if (matchedUser == null) return;

    showDialog(
      context: context,
      builder: (_) => MatchFoundDialog(
        matchedUser: matchedUser,
        onContinue: discoverNotifier.dismissMatchDialog,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final discoverNotifier = ref.read(discoverProvider.notifier);

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Expanded(child: PotentialMatchCard(profile: profile)),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleActionButton(
                tooltip: 'Pass',
                icon: Icons.close,
                color: Colors.red,
                onPressed: discoverNotifier.passCurrentProfile,
              ),
              const SizedBox(width: 32),
              CircleActionButton(
                tooltip: 'Like',
                icon: Icons.favorite,
                color: brandPink,
                onPressed: () => _likeCurrentProfile(context, ref),
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
