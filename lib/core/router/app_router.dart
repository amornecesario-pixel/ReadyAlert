import 'package:go_router/go_router.dart';

import '../../features/alerts/presentation/alerts_page.dart';
import '../../features/auth/presentation/login_page.dart';
import '../../features/groups/presentation/groups_page.dart';
import '../../features/groups/presentation/home_page.dart';
import '../../features/profile/presentation/profile_page.dart';
import '../../shared/widgets/app_shell.dart';

final appRouter = GoRouter(
  initialLocation: '/login',
  routes: <RouteBase>[
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => AppShell(navigationShell: navigationShell),
      branches: <StatefulShellBranch>[
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(path: '/home', builder: (context, state) => const HomePage()),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(path: '/alerts', builder: (context, state) => const AlertsPage()),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(path: '/groups', builder: (context, state) => const GroupsPage()),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(path: '/profile', builder: (context, state) => const ProfilePage()),
          ],
        ),
      ],
    ),
  ],
);
