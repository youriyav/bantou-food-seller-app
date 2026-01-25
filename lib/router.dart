import 'package:innov/features/dashboard/view/dashboard_view.dart';
import 'package:innov/features/detail-projet/view/project_detail_page.dart';
import 'package:innov/features/login/view/login.dart';
import 'package:innov/features/pos/view/pos_menu_view.dart';
import 'package:innov/features/projet/view/projet_view.dart';
import 'package:innov/features/splash_screen.dart'; // 1. Import SplashScreen
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  initialLocation: '/splash',
  routes: <RouteBase>[
    // 2. Add the SplashScreen route at the root level
    GoRoute(
      path: '/splash',
      builder: (BuildContext context, GoRouterState state) {
        return const SplashScreen();
      },
    ),
    // 3. The Login route is now a top-level route
    GoRoute(
      path: '/login',
      builder: (BuildContext context, GoRouterState state) {
        return const Login();
      },
    ),
    // 4. The Dashboard route is now a sibling, not a child
    GoRoute(
      path: '/dashboard',
      builder: (BuildContext context, GoRouterState state) {
        return const PosMainView(); //DashboardView();
      },
    ),
    // 5. The Projects route is also a sibling
    GoRoute(
        path: '/projets',
        builder: (BuildContext context, GoRouterState state) {
          return const ProjectView();
        },
        routes: <RouteBase>[
          // 6. The detail route now correctly uses a path parameter
          GoRoute(
            path: ':projectId', // e.g., /projets/123
            builder: (BuildContext context, GoRouterState state) {
              // Extract the projectId from the route state
              final projectId = state.pathParameters['projectId']!;
              return ProjectDetailsView(projectId: projectId);
            },
          ),
        ]),
  ],
);
