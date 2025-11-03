import 'package:go_router/go_router.dart';
import 'package:sentinel_health/presentation/screens/assessment/evaluation.dart';
import 'package:sentinel_health/presentation/screens/assessment/evaluation_stress.dart';
import 'package:sentinel_health/presentation/screens/auth/login.dart';
import 'package:sentinel_health/presentation/screens/auth/profile_setup.dart';
import 'package:sentinel_health/presentation/screens/auth/register.dart';
import 'package:sentinel_health/presentation/screens/home/home.dart';
import 'package:sentinel_health/presentation/screens/onboarding/onboarding1.dart';
import 'package:sentinel_health/presentation/screens/splash_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: _routes,
    // redirect: _globalRedirect, // ← à activer plus tard pour la gestion d'auth
    // refreshListenable: someAuthNotifier, // ← utile avec Riverpod ou Provider
  );

  static final List<GoRoute> _routes = [
    GoRoute(
      path: '/splash',
      name: RouteNames.splashScreen,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/login',
      name: RouteNames.login,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      name: RouteNames.register,
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/profile-setup',
      name: RouteNames.profileSetup,
      builder: (context, state) => const ProfileSetupScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      name: RouteNames.onboarding,
      builder: (context, state) => const OnboardingScreen1(),
    ),
    GoRoute(
      path: '/home',
      name: RouteNames.home,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/assessment',
      name: RouteNames.assesstment,
      builder: (context, state) => const EvaluationScreen(),
    ),
    GoRoute(
      path: '/assessment/sleep',
      name: RouteNames.sleep,
      builder: (context, state) => const DailyAssessmentScreen(),
    ),
  ];
}

class RouteNames {
  static const splashScreen = 'splashScreen';
  static const login = 'login';
  static const register = 'register';
  static const profileSetup = 'profileSetup';
  static const onboarding = 'onboarding';
  static const home = 'home';
  static const assesstment = 'assessment';
  static const sleep = 'sleep';
}
