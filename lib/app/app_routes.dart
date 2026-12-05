import 'package:flutter/material.dart';
import 'package:student_profile_application/screens/contact/contact_screen.dart';
import 'package:student_profile_application/screens/education/education_screen.dart';
import 'package:student_profile_application/screens/home/home_screen.dart';
import 'package:student_profile_application/screens/profile/student_profile_screen.dart';
import 'package:student_profile_application/screens/projects/projects_screen.dart';
import 'package:student_profile_application/screens/skills/skills_screen.dart';
import 'package:student_profile_application/screens/splash/splash_screen.dart';

/// Centralized route definitions and smooth page transition builder.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String skills = '/skills';
  static const String education = '/education';
  static const String projects = '/projects';
  static const String contact = '/contact';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _buildPageRoute(
          settings: settings,
          builder: (_) => const SplashScreen(),
        );
      case home:
        return _buildPageRoute(
          settings: settings,
          builder: (_) => const HomeScreen(),
        );
      case profile:
        return _buildPageRoute(
          settings: settings,
          builder: (_) => const StudentProfileScreen(),
        );
      case skills:
        return _buildPageRoute(
          settings: settings,
          builder: (_) => const SkillsScreen(),
        );
      case education:
        return _buildPageRoute(
          settings: settings,
          builder: (_) => const EducationScreen(),
        );
      case projects:
        return _buildPageRoute(
          settings: settings,
          builder: (_) => const ProjectsScreen(),
        );
      case contact:
        return _buildPageRoute(
          settings: settings,
          builder: (_) => const ContactScreen(),
        );
      default:
        return _buildPageRoute(
          settings: settings,
          builder: (_) => const HomeScreen(),
        );
    }
  }

  static PageRouteBuilder<T> _buildPageRoute<T>({
    required RouteSettings settings,
    required WidgetBuilder builder,
  }) {
    return PageRouteBuilder<T>(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 320),
      reverseTransitionDuration: const Duration(milliseconds: 260),
      pageBuilder: (context, animation, secondaryAnimation) => builder(context),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final CurvedAnimation curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        final Animation<Offset> slideAnimation = Tween<Offset>(
          begin: const Offset(0, 0.03),
          end: Offset.zero,
        ).animate(curved);

        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: slideAnimation,
            child: child,
          ),
        );
      },
    );
  }
}
