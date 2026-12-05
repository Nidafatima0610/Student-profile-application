import 'package:flutter/material.dart';

/// Immutable data model representing the student's portfolio profile.
class StudentProfile {
  const StudentProfile({
    required this.appName,
    required this.portfolioLabel,
    required this.fullName,
    required this.academicTitle,
    required this.internshipTrack,
    required this.tagline,
    required this.shortIntroduction,
    required this.university,
    required this.degreeProgram,
    required this.academicStatus,
    required this.location,
    required this.biography,
    required this.statusLabel,
    required this.avatarAssetPath,
    required this.brandMarkAssetPath,
  });

  final String appName;
  final String portfolioLabel;
  final String fullName;
  final String academicTitle;
  final String internshipTrack;
  final String tagline;
  final String shortIntroduction;
  final String university;
  final String degreeProgram;
  final String academicStatus;
  final String location;
  final String biography;
  final String statusLabel;
  final String avatarAssetPath;
  final String brandMarkAssetPath;
}

/// Data model for primary portfolio navigation destinations on the Home Screen.
class PortfolioNavItem {
  const PortfolioNavItem({
    required this.title,
    required this.subtitle,
    required this.routeName,
    required this.icon,
    required this.badgeLabel,
  });

  final String title;
  final String subtitle;
  final String routeName;
  final IconData icon;
  final String badgeLabel;
}
