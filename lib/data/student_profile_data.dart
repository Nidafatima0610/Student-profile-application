import 'package:flutter/material.dart';
import 'package:student_profile_application/app/app_routes.dart';
import 'package:student_profile_application/models/student_profile.dart';

/// Centralized student profile data.
///
/// UI screens read exclusively from this data source.
abstract final class StudentProfileData {
  static const StudentProfile current = StudentProfile(
    appName: 'DevFolio',
    portfolioLabel: 'Student Developer Portfolio',
    fullName: 'Nida Fatima',
    academicTitle: 'Computer Science Graduate · Flutter Developer',
    internshipTrack: 'Devixo Solutions · App Development Internship',
    tagline:
        'Crafting modern, responsive mobile applications with Flutter & Dart.',
    shortIntroduction:
        'Computer Science Graduate | Flutter Developer | Passionate about building modern and user-friendly mobile applications.',
    university: 'The Islamia University of Bahawalpur',
    degreeProgram: 'BS Computer Science',
    academicStatus: 'Graduated',
    location: 'Bahawalpur, Pakistan',
    biography:
        'I am a Computer Science graduate from The Islamia University of Bahawalpur, with an interest in mobile application development and modern technologies. I enjoy turning ideas into practical digital solutions and developing user-friendly applications using Flutter and Dart. Through hands-on projects and development experience, I continue to strengthen my technical skills and explore new opportunities in software development.',
    statusLabel: 'Graduated · Devixo Intern',
    avatarAssetPath: 'assets/images/student_avatar.png',
    brandMarkAssetPath: 'assets/icons/app_mark.png',
  );

  /// Active navigation destinations shown on the Home Screen.
  static const List<PortfolioNavItem> homeDestinations = <PortfolioNavItem>[
    PortfolioNavItem(
      title: 'Student Profile',
      subtitle:
          'Academic standing, university details, location, and personal biography.',
      routeName: AppRoutes.profile,
      icon: Icons.badge_outlined,
      badgeLabel: 'Identity',
    ),
    PortfolioNavItem(
      title: 'Skills',
      subtitle:
          'Flutter, Dart, Python, C++, Java, and Git & GitHub capabilities.',
      routeName: AppRoutes.skills,
      icon: Icons.code_rounded,
      badgeLabel: '6 Core',
    ),
    PortfolioNavItem(
      title: 'Education',
      subtitle:
          'Degree program, institute, academic dates, and progression timeline.',
      routeName: AppRoutes.education,
      icon: Icons.school_outlined,
      badgeLabel: 'Timeline',
    ),
    PortfolioNavItem(
      title: 'Projects',
      subtitle:
          'Featured software showcase with tech stacks and GitHub links.',
      routeName: AppRoutes.projects,
      icon: Icons.layers_outlined,
      badgeLabel: '3 Entries',
    ),
    PortfolioNavItem(
      title: 'Contact',
      subtitle:
          'Email, phone, location, GitHub, LinkedIn, and portfolio links.',
      routeName: AppRoutes.contact,
      icon: Icons.alternate_email_rounded,
      badgeLabel: 'Connect',
    ),
  ];
}
