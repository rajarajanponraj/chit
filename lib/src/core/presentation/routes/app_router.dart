import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myapp/src/features/admin/presentation/screens/admin_dashboard_screen.dart';
import 'package:myapp/src/features/agent/presentation/screens/agent_dashboard_screen.dart';
import 'package:myapp/src/features/agent/presentation/screens/customer_detail_screen.dart';
import 'package:myapp/src/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:myapp/src/features/auth/presentation/screens/splash_screen.dart';
import 'package:myapp/src/features/auth/presentation/screens/onboarding_screen.dart';
import 'package:myapp/src/features/auth/presentation/screens/login_screen.dart';
import 'package:myapp/src/features/auth/presentation/screens/agent_login_screen.dart';
import 'package:myapp/src/features/auth/presentation/screens/admin_login_screen.dart';
import 'package:myapp/src/features/chit_fund/presentation/screens/auction_screen.dart';
import 'package:myapp/src/features/chit_fund/presentation/screens/payment_screen.dart';
import 'package:myapp/src/features/customer/presentation/screens/customer_dashboard_screen.dart';
import 'package:myapp/src/features/customer/presentation/screens/customer_profile_screen.dart';

// Helper class to notify GoRouter of auth state changes
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen(
          (dynamic _) => notifyListeners(),
        );
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: GoRouterRefreshStream(authRepository.authStateChanges),
    redirect: (context, state) {
      final user = ref.read(firebaseAuthProvider).currentUser;
      final loggedIn = user != null;

      final publicRoutes = ['/', '/onboarding', '/login', '/agent-login', '/admin-login'];
      final isPublicRoute = publicRoutes.contains(state.matchedLocation);

      if (loggedIn) {
        if (isPublicRoute) {
          // This will need to be updated with role-based redirection
          return '/customer-dashboard';
        }
      } else {
        if (!isPublicRoute) {
          return '/login';
        }
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/agent-login',
        builder: (context, state) => const AgentLoginScreen(),
      ),
      GoRoute(
        path: '/admin-login',
        builder: (context, state) => const AdminLoginScreen(),
      ),
      GoRoute(
        path: '/customer-dashboard',
        builder: (context, state) => const CustomerDashboardScreen(),
        routes: [
          GoRoute(
            path: 'profile',
            builder: (context, state) => const CustomerProfileScreen(),
          ),
          GoRoute(
            path: 'auction',
            builder: (context, state) => const AuctionScreen(),
          ),
          GoRoute(
            path: 'payment',
            builder: (context, state) => const PaymentScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/agent-dashboard',
        builder: (context, state) => const AgentDashboardScreen(),
        routes: [
          GoRoute(
            path: 'customer/:id',
            builder: (context, state) => CustomerDetailScreen(
              customerId: state.pathParameters['id']!,
            ),
          ),
        ]
      ),
      GoRoute(
        path: '/admin-dashboard',
        builder: (context, state) => const AdminDashboardScreen(),
      ),
    ],
  );
});
