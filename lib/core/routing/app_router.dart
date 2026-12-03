import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hoqooq/features/auth/presentation/view/login_view.dart';
import 'package:hoqooq/features/auth/presentation/view/register_view.dart';
import 'package:hoqooq/features/onboarding/presentation/view/onboarding_view.dart';
import 'package:hoqooq/features/splash/presentation/view/splash_view.dart';

abstract class AppRouter {
  static const kHomeView = '/homeView';
  static const kOnboardingView = '/onboardingView';
  static const kLoginView = '/loginView';

  static const kRegisterView = '/registerView';
  static final GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return const SplashView(); // by defualt
        },
      ),
      GoRoute(
        path: kOnboardingView,
        builder: (BuildContext context, GoRouterState state) {
          return const OnboardingView();
        },
      ),
      GoRoute(
        path: kLoginView,
        builder: (BuildContext context, GoRouterState state) {
          return const LoginView();
        },
      ),

      // todo : don't forget this
      GoRoute(
        path: kHomeView,
        builder: (BuildContext context, state) =>
            const Scaffold(body: Center(child: Text('Home'))),
      ),

      GoRoute(
        path:kRegisterView,
         builder: (context, state) => const RegisterView(), 
      )
    ],
  );
}
