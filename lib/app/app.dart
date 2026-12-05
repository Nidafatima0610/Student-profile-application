import 'package:flutter/material.dart';
import 'package:student_profile_application/app/app_routes.dart';
import 'package:student_profile_application/app/app_theme.dart';
import 'package:student_profile_application/data/student_profile_data.dart';

/// Root widget configuring theming, navigation, and initial route.
class StudentProfileApp extends StatelessWidget {
  const StudentProfileApp({
    super.key,
    this.initialRoute = AppRoutes.splash,
  });

  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: StudentProfileData.current.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: initialRoute,
      onGenerateInitialRoutes: (String routeName) => <Route<dynamic>>[
        AppRoutes.onGenerateRoute(RouteSettings(name: routeName)),
      ],
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
