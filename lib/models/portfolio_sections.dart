import 'package:flutter/material.dart';

/// Represents a technical skill item without fabricated proficiency metrics.
class SkillItem {
  const SkillItem({
    required this.name,
    required this.category,
    required this.summary,
    required this.icon,
  });

  final String name;
  final String category;
  final String summary;
  final IconData icon;
}

/// Groups related skills under a clear section category.
class SkillGroup {
  const SkillGroup({
    required this.title,
    required this.subtitle,
    required this.skills,
  });

  final String title;
  final String subtitle;
  final List<SkillItem> skills;
}

/// Centralized academic record displayed on the Education screen.
class EducationRecord {
  const EducationRecord({
    required this.degreeProgram,
    required this.university,
    this.startingYear,
    this.graduationYear,
    required this.academicStatus,
    required this.academicFocusNote,
  });

  final String degreeProgram;
  final String university;
  final String? startingYear;
  final String? graduationYear;
  final String academicStatus;
  final String academicFocusNote;
}

/// Milestone node for the academic timeline layout.
class EducationMilestone {
  const EducationMilestone({
    required this.periodLabel,
    required this.title,
    required this.detail,
    required this.icon,
    required this.isCurrent,
  });

  final String periodLabel;
  final String title;
  final String detail;
  final IconData icon;
  final bool isCurrent;
}

/// Showcase model for a student project entry.
class ProjectItem {
  const ProjectItem({
    required this.title,
    required this.categoryLabel,
    required this.description,
    required this.technologies,
    required this.icon,
    this.imageAssetPath,
    this.githubUrl,
    this.isPlaceholder = false,
  });

  final String title;
  final String categoryLabel;
  final String description;
  final List<String> technologies;
  final IconData icon;
  final String? imageAssetPath;
  final String? githubUrl;
  final bool isPlaceholder;
}

/// Interactive or informational contact channel shown on the Contact screen.
class ContactItem {
  const ContactItem({
    required this.label,
    required this.displayValue,
    required this.icon,
    this.actionUri,
    this.helperLabel,
  });

  final String label;
  final String displayValue;
  final IconData icon;
  final String? actionUri;
  final String? helperLabel;
}
