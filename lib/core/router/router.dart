import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/best_stories/screens/best_stories_screen.dart';
import '../../features/new_stories/screens/new_stories_screen.dart';
import '../../features/story_details/screens/story_details_screen.dart';
import '../../features/top_stories/screens/top_stories_screen.dart';

final router = GoRouter(
  initialLocation: '/top',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return ScaffoldWithNavBar(child: child);
      },
      routes: [
        GoRoute(
          path: '/top',
          builder: (context, state) => const TopStoriesScreen(),
        ),
        GoRoute(
          path: '/best',
          builder: (context, state) => const BestStoriesScreen(),
        ),
        GoRoute(
          path: '/new',
          builder: (context, state) => const NewStoriesScreen(),
        ),
      ],
    ),
    GoRoute(
      path: '/story/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        final from = state.uri.queryParameters['from'] ?? '/top';
        return StoryDetailsScreen(storyId: id, previousRoute: from);
      },
    ),
  ],
);

class ScaffoldWithNavBar extends StatelessWidget {
  final Widget child;

  const ScaffoldWithNavBar({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(icon: Icon(Icons.trending_up), label: 'Top'),
          NavigationDestination(icon: Icon(Icons.star), label: 'Best'),
          NavigationDestination(icon: Icon(Icons.new_releases), label: 'New'),
        ],
        onDestinationSelected: (index) {
          switch (index) {
            case 0:
              context.go('/top');
              break;
            case 1:
              context.go('/best');
              break;
            case 2:
              context.go('/new');
              break;
          }
        },
        selectedIndex: _calculateSelectedIndex(context),
      ),
    );
  }

  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.path;
    if (location.startsWith('/top')) return 0;
    if (location.startsWith('/best')) return 1;
    if (location.startsWith('/new')) return 2;
    return 0;
  }
}
