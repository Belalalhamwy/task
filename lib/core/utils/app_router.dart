import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:task/feature_HomePage/home_page.dart';
import 'package:task/feature_LoginPage/login_page_view.dart';

abstract class AppRouter {
  static String KHomePage = '/homePage';
  static String KLoginPage = '/';
  static final GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: KLoginPage = '/',
        builder: (BuildContext context, GoRouterState state) {
          return const LoginPage();
        },
      ),
      GoRoute(
        path: KHomePage,
        pageBuilder: (context, state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const HomePage(),
            transitionDuration: Duration(milliseconds: 1200),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
          );
        },
      ),
    ],
  );
}
