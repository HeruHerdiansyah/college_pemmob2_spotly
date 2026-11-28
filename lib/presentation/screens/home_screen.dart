import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/ui_providers.dart';
import '../widgets/bottom_navigation.dart';
import 'explore_screen.dart';
import 'favorites_tab.dart';
import 'profile_tab.dart';

/// The single application screen. All three tabs live inside one [Scaffold];
/// switching tabs only changes the selected index (no new routes).
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(selectedTabProvider);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: IndexedStack(
          index: index,
          children: const [ExploreScreen(), FavoritesTab(), ProfileTab()],
        ),
      ),
      bottomNavigationBar: const AppBottomNavigation(),
    );
  }
}
