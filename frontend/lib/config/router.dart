import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:safechild_ai/screens/splash_screen.dart';
import 'package:safechild_ai/screens/auth/login_screen.dart';
import 'package:safechild_ai/screens/auth/register_screen.dart';
import 'package:safechild_ai/screens/dashboard/dashboard_screen.dart';
import 'package:safechild_ai/screens/children/children_list_screen.dart';
import 'package:safechild_ai/screens/children/child_detail_screen.dart';
import 'package:safechild_ai/screens/children/add_child_screen.dart';
import 'package:safechild_ai/screens/alerts/alerts_screen.dart';
import 'package:safechild_ai/screens/reports/reports_screen.dart';
import 'package:safechild_ai/screens/settings/settings_screen.dart';
import 'package:safechild_ai/screens/child_mode/child_mode_screen.dart';

/// Configuration du routeur GoRouter pour la navigation dans SafeChild AI
final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    // Splash Screen
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (BuildContext context, GoRouterState state) {
        return const SplashScreen();
      },
    ),

    // Authentication Routes
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (BuildContext context, GoRouterState state) {
        return const LoginScreen();
      },
    ),

    GoRoute(
      path: '/register',
      name: 'register',
      builder: (BuildContext context, GoRouterState state) {
        return const RegisterScreen();
      },
    ),

    // Main Dashboard Route with nested navigation
    GoRoute(
      path: '/dashboard',
      name: 'dashboard',
      builder: (BuildContext context, GoRouterState state) {
        return const DashboardScreen();
      },
    ),

    // Children Management Routes
    GoRoute(
      path: '/children',
      name: 'children-list',
      builder: (BuildContext context, GoRouterState state) {
        return const ChildrenListScreen();
      },
    ),

    GoRoute(
      path: '/children/:id',
      name: 'child-detail',
      builder: (BuildContext context, GoRouterState state) {
        final childId = state.pathParameters['id']!;
        return ChildDetailScreen(childId: childId);
      },
    ),

    GoRoute(
      path: '/children/add',
      name: 'add-child',
      builder: (BuildContext context, GoRouterState state) {
        return const AddChildScreen();
      },
    ),

    // Alerts Route
    GoRoute(
      path: '/alerts',
      name: 'alerts',
      builder: (BuildContext context, GoRouterState state) {
        return const AlertsScreen();
      },
    ),

    // Reports Route
    GoRoute(
      path: '/reports/:childId',
      name: 'reports',
      builder: (BuildContext context, GoRouterState state) {
        final childId = state.pathParameters['childId']!;
        return ReportsScreen(childId: childId);
      },
    ),

    // Settings Route
    GoRoute(
      path: '/settings',
      name: 'settings',
      builder: (BuildContext context, GoRouterState state) {
        return const SettingsScreen();
      },
    ),

    // Child Mode Route (Interface simplifiée pour l'enfant)
    GoRoute(
      path: '/child-mode',
      name: 'child-mode',
      builder: (BuildContext context, GoRouterState state) {
        return const ChildModeScreen();
      },
    ),
  ],

  // Gestion des erreurs de navigation
  errorBuilder: (BuildContext context, GoRouterState state) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Erreur'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Page non trouvée'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go('/dashboard'),
              child: const Text('Retour au tableau de bord'),
            ),
          ],
        ),
      ),
    );
  },

  // Redirect logic pour l'authentification
  redirect: (BuildContext context, GoRouterState state) {
    // Logique de redirection basée sur l'authentification
    // sera gérée dans main.dart avec les providers
    return null;
  },
);
