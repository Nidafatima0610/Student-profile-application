import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:student_profile_application/app/app.dart';
import 'package:student_profile_application/app/app_routes.dart';
import 'package:student_profile_application/data/portfolio_data.dart';
import 'package:student_profile_application/data/student_profile_data.dart';
import 'package:student_profile_application/models/student_profile.dart';
import 'package:student_profile_application/screens/contact/contact_screen.dart';
import 'package:student_profile_application/screens/education/education_screen.dart';
import 'package:student_profile_application/screens/home/home_screen.dart';
import 'package:student_profile_application/screens/profile/student_profile_screen.dart';
import 'package:student_profile_application/screens/projects/projects_screen.dart';
import 'package:student_profile_application/screens/skills/skills_screen.dart';
import 'package:student_profile_application/screens/splash/splash_screen.dart';
import 'package:student_profile_application/utils/link_launcher.dart';

void main() {
  final StudentProfile profile = StudentProfileData.current;

  tearDown(() {
    LinkLauncher.debugLauncherOverride = null;
  });

  testWidgets('SplashScreen renders branding and auto-navigates to HomeScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const StudentProfileApp());

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text(profile.appName), findsOneWidget);
    expect(find.text(profile.fullName), findsOneWidget);
    expect(find.text('Preparing portfolio...'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(SplashScreen), findsNothing);
  });

  testWidgets('HomeScreen navigates to StudentProfileScreen and back',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const StudentProfileApp(initialRoute: AppRoutes.home),
    );
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Nida Fatima'), findsOneWidget);
    expect(find.text(profile.academicTitle), findsOneWidget);
    expect(find.text(profile.shortIntroduction), findsOneWidget);

    final Finder ctaButton = find.text('View Student Profile');
    await tester.ensureVisible(ctaButton);
    await tester.tap(ctaButton);
    await tester.pumpAndSettle();

    expect(find.byType(StudentProfileScreen), findsOneWidget);
    expect(find.text('The Islamia University of Bahawalpur'), findsOneWidget);
    expect(find.text('BS Computer Science'), findsOneWidget);
    expect(find.text('Graduated'), findsOneWidget);
    expect(find.text('Bahawalpur, Pakistan'), findsOneWidget);
    expect(find.text(profile.biography), findsOneWidget);

    final Finder backButton = find.text('Back to Home');
    await tester.ensureVisible(backButton);
    await tester.tap(backButton);
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);

    final Finder navTile = find.text('Student Profile');
    await tester.ensureVisible(navTile);
    await tester.tap(navTile);
    await tester.pumpAndSettle();

    expect(find.byType(StudentProfileScreen), findsOneWidget);
  });

  testWidgets('HomeScreen navigates to Skills, Education, Projects, and Contact',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const StudentProfileApp(initialRoute: AppRoutes.home),
    );
    await tester.pumpAndSettle();

    // 1. Skills
    final Finder skillsTile = find.text('Skills');
    await tester.ensureVisible(skillsTile);
    await tester.tap(skillsTile);
    await tester.pumpAndSettle();
    expect(find.byType(SkillsScreen), findsOneWidget);
    for (final String skill in <String>[
      'Flutter',
      'Dart',
      'Python',
      'C++',
      'Java',
      'Git & GitHub',
    ]) {
      expect(find.text(skill), findsAtLeastNWidgets(1));
    }
    await tester.ensureVisible(find.text('Back to Home'));
    await tester.tap(find.text('Back to Home'));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);

    // 2. Education
    final Finder educationTile = find.text('Education');
    await tester.ensureVisible(educationTile);
    await tester.tap(educationTile);
    await tester.pumpAndSettle();
    expect(find.byType(EducationScreen), findsOneWidget);
    expect(find.text(PortfolioData.education.degreeProgram), findsAtLeastNWidgets(1));
    expect(find.text(PortfolioData.education.university), findsAtLeastNWidgets(1));
    expect(find.text('Enrollment'), findsOneWidget);
    expect(find.text('Completed'), findsOneWidget);
    expect(
      find.text(PortfolioData.education.academicStatus),
      findsAtLeastNWidgets(1),
    );
    expect(find.textContaining('Placeholder'), findsNothing);
    await tester.ensureVisible(find.text('Back to Home'));
    await tester.tap(find.text('Back to Home'));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);

    // 3. Projects
    final Finder projectsTile = find.text('Projects');
    await tester.ensureVisible(projectsTile);
    await tester.tap(projectsTile);
    await tester.pumpAndSettle();
    expect(find.byType(ProjectsScreen), findsOneWidget);
    expect(PortfolioData.projects.length, greaterThanOrEqualTo(3));
    expect(find.text(PortfolioData.projects.first.title), findsOneWidget);
    expect(find.text(PortfolioData.projects[1].title), findsOneWidget);
    expect(find.text(PortfolioData.projects[2].title), findsOneWidget);
    expect(find.text('GitHub repository link not yet added'), findsNWidgets(3));
    expect(find.textContaining('Placeholder'), findsNothing);

    await tester.ensureVisible(find.text('Back to Home'));
    await tester.tap(find.text('Back to Home'));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);

    // 4. Contact
    final Finder contactTile = find.text('Contact');
    await tester.ensureVisible(contactTile);
    await tester.tap(contactTile);
    await tester.pumpAndSettle();
    expect(find.byType(ContactScreen), findsOneWidget);
    for (final String label in <String>[
      'EMAIL',
      'PHONE',
      'LOCATION',
      'GITHUB',
      'LINKEDIN',
      'PORTFOLIO',
    ]) {
      expect(find.text(label), findsOneWidget);
    }
    expect(find.text('Bahawalpur, Pakistan'), findsOneWidget);
    expect(find.text('Not provided yet'), findsNWidgets(5));
    expect(find.textContaining('Placeholder'), findsNothing);

    // Unavailable contact items remain safely non-clickable.
    await tester.tap(find.text('EMAIL'));
    await tester.pumpAndSettle();
    expect(find.byType(SnackBar), findsNothing);

    await tester.ensureVisible(find.text('Back to Home'));
    await tester.tap(find.text('Back to Home'));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('LinkLauncher validates placeholders and launches valid URIs',
      (WidgetTester tester) async {
    expect(LinkLauncher.isValidActionTarget(null), isFalse);
    expect(
      LinkLauncher.isValidActionTarget('https://github.com/your-username/repo'),
      isFalse,
    );
    expect(
      LinkLauncher.isValidActionTarget('mailto:your.email@placeholder.example'),
      isFalse,
    );
    expect(
      LinkLauncher.isValidActionTarget('tel:+0000000000'),
      isFalse,
    );
    expect(
      LinkLauncher.isValidActionTarget('https://github.com/flutter/flutter'),
      isTrue,
    );
    expect(
      LinkLauncher.isValidActionTarget('mailto:dev@devixo.example.org'),
      isTrue,
    );
    expect(
      LinkLauncher.isValidActionTarget('tel:+923001234567'),
      isTrue,
    );

    Uri? launchedUri;
    LinkLauncher.debugLauncherOverride = (Uri uri) async {
      launchedUri = uri;
      return true;
    };

    late BuildContext capturedContext;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (BuildContext context) {
              capturedContext = context;
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );

    final LinkLaunchOutcome invalidOutcome = await LinkLauncher.open(
      capturedContext,
      rawUrl: 'https://github.com/your-username/demo',
      label: 'GitHub',
    );
    expect(invalidOutcome, LinkLaunchOutcome.placeholderOrInvalid);
    expect(launchedUri, isNull);

    final LinkLaunchOutcome validOutcome = await LinkLauncher.open(
      capturedContext,
      rawUrl: 'https://github.com/flutter/flutter',
      label: 'GitHub',
    );
    expect(validOutcome, LinkLaunchOutcome.launched);
    expect(launchedUri, Uri.parse('https://github.com/flutter/flutter'));
  });

  testWidgets('Touch targets and high text scaling remain accessible on 320x568',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(1.35)),
        child: StudentProfileApp(initialRoute: AppRoutes.home),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    final Size ctaSize = tester.getSize(find.byType(ElevatedButton));
    expect(ctaSize.height, greaterThanOrEqualTo(48.0));

    final Size iconBtnSize =
        tester.getSize(find.byTooltip('Open Student Profile'));
    expect(iconBtnSize.width, greaterThanOrEqualTo(48.0));
    expect(iconBtnSize.height, greaterThanOrEqualTo(48.0));

    await tester.tap(find.byTooltip('Open Student Profile'));
    await tester.pumpAndSettle();
    expect(find.byType(StudentProfileScreen), findsOneWidget);
    expect(tester.takeException(), isNull);

    final Size backBtnSize = tester.getSize(find.byType(OutlinedButton));
    expect(backBtnSize.height, greaterThanOrEqualTo(48.0));
  });

  group('Responsive layout verification across Android screen sizes', () {
    const Map<String, Size> screenSizes = <String, Size>{
      'small_android_320x568': Size(320, 568),
      'normal_android_390x844': Size(390, 844),
      'large_android_800x1280': Size(800, 1280),
    };

    const Map<String, String> allRoutes = <String, String>{
      'Home': AppRoutes.home,
      'StudentProfile': AppRoutes.profile,
      'Skills': AppRoutes.skills,
      'Education': AppRoutes.education,
      'Projects': AppRoutes.projects,
      'Contact': AppRoutes.contact,
    };

    for (final MapEntry<String, Size> sizeEntry in screenSizes.entries) {
      testWidgets('Renders SplashScreen without overflow on ${sizeEntry.key}',
          (WidgetTester tester) async {
        tester.view.physicalSize = sizeEntry.value;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          const MediaQuery(
            data: MediaQueryData(textScaler: TextScaler.linear(1.2)),
            child: StudentProfileApp(),
          ),
        );
        await tester.pump(const Duration(milliseconds: 300));
        expect(tester.takeException(), isNull);

        await tester.pump(const Duration(milliseconds: 1300));
        await tester.pumpAndSettle();
        expect(find.byType(HomeScreen), findsOneWidget);
        expect(tester.takeException(), isNull);
      });

      for (final MapEntry<String, String> routeEntry in allRoutes.entries) {
        testWidgets(
            'Renders ${routeEntry.key} without overflow on ${sizeEntry.key}',
            (WidgetTester tester) async {
          tester.view.physicalSize = sizeEntry.value;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          await tester.pumpWidget(
            MediaQuery(
              data: const MediaQueryData(textScaler: TextScaler.linear(1.2)),
              child: StudentProfileApp(initialRoute: routeEntry.value),
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);

          await tester.drag(
            find.byType(SingleChildScrollView),
            const Offset(0, -300),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        });
      }
    }
  });
}
