import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../screens/home/home_screen.dart';
import '../screens/care_guide/care_guide_screen.dart';
import '../screens/care_guide/step_detail_screen.dart';
import '../screens/sos/sos_screen.dart';
import '../screens/notes/notes_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../providers/auth_provider.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'root');
  static final GlobalKey<NavigatorState> _shellNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'shell');

  static GoRouter createRouter(WidgetRef ref) {
    return GoRouter(
      navigatorKey: _rootNavigatorKey,
      initialLocation: '/',
      refreshListenable: _AuthStateListenable(ref),
      redirect: (context, state) {
        final authStatus = ref.read(authProvider);
        final location = state.uri.toString();

        if (authStatus == AuthStatus.loading) return null;

        final isAuthRoute =
            location == '/login' || location == '/register';

        // Logged in → kick out of auth screens
        if (authStatus == AuthStatus.loggedIn && isAuthRoute) {
          return '/';
        }

        // No account → force to auth if trying to access app, but allow
        // navigating freely between /login and /register
        if (authStatus == AuthStatus.noAccount && !isAuthRoute) {
          return '/register';
        }

        // Logged out → same: allow both auth routes, guard app routes
        if (authStatus == AuthStatus.loggedOut && !isAuthRoute) {
          return '/login';
        }

        return null;
      },
      routes: [
        // ── Auth routes ────────────────────────────────────────────────────
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/register',
          builder: (context, state) => const RegisterScreen(),
        ),

        // ── App shell with bottom nav ──────────────────────────────────────
        ShellRoute(
          navigatorKey: _shellNavigatorKey,
          builder: (context, state, child) {
            return _ScaffoldWithBottomNav(child: child);
          },
          routes: [
            GoRoute(
              path: '/',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: HomeScreen()),
            ),
            GoRoute(
              path: '/care-guide',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: CareGuideScreen()),
            ),
            GoRoute(
              path: '/sos',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: SOSScreen()),
            ),
            GoRoute(
              path: '/notes',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: NotesScreen()),
            ),
            GoRoute(
              path: '/profile',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: ProfileScreen()),
            ),
          ],
        ),

        // ── Full-screen detail routes ──────────────────────────────────────
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/care-guide/:id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return StepDetailScreen(conditionId: id);
          },
        ),
      ],
    );
  }
}

class _AuthStateListenable extends ChangeNotifier {
  _AuthStateListenable(WidgetRef ref) {
    ref.listen<AuthStatus>(authProvider, (_, __) => notifyListeners());
  }
}

class _ScaffoldWithBottomNav extends StatelessWidget {
  final Widget child;

  const _ScaffoldWithBottomNav({required this.child});

  int _locationToIndex(String location) {
    if (location.startsWith('/care-guide')) return 1;
    if (location.startsWith('/sos')) return 2;
    if (location.startsWith('/notes')) return 3;
    if (location.startsWith('/profile')) return 4;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final currentIndex = _locationToIndex(location);

    return Scaffold(
      body: child,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: const Color(0xFFE0E6F0), width: 1),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 12,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          backgroundColor: Colors.transparent,
          elevation: 0,
          onTap: (index) {
            switch (index) {
              case 0:
                context.go('/');
              case 1:
                context.go('/care-guide');
              case 2:
                context.go('/sos');
              case 3:
                context.go('/notes');
              case 4:
                context.go('/profile');
            }
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.medical_services_outlined),
              activeIcon: Icon(Icons.medical_services_rounded),
              label: 'First Aid',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.emergency_outlined),
              activeIcon: Icon(Icons.emergency),
              label: 'Emergency',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.notifications_outlined),
              activeIcon: Icon(Icons.notifications_rounded),
              label: 'Notes',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded),
              activeIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
