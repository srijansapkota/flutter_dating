import 'package:datingappflutter/features/messages/screens/messages_screen.dart';
import 'package:datingappflutter/features/discover/screens/discover_screen.dart';
import 'package:datingappflutter/features/matches/screens/matches_list_screen.dart';
import 'package:datingappflutter/features/profile/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  static const _discoverTabIndex = 0;

  int _selectedTabIndex = _discoverTabIndex;

  void _selectTab(int tabIndex) {
    setState(() => _selectedTabIndex = tabIndex);
  }

  List<Widget> get _tabScreens => [
    const DiscoverScreen(),
    MatchesListScreen(onStartDiscovering: () => _selectTab(_discoverTabIndex)),
    MessagesScreen(onStartDiscovering: () => _selectTab(_discoverTabIndex)),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedTabIndex, children: _tabScreens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTabIndex,
        onDestinationSelected: _selectTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Discover',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_outline),
            selectedIcon: Icon(Icons.favorite),
            label: 'Matches',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            selectedIcon: Icon(Icons.chat_bubble),
            label: 'Messages',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
