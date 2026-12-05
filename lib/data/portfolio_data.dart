import 'package:flutter/material.dart';
import 'package:student_profile_application/data/student_profile_data.dart';
import 'package:student_profile_application/models/portfolio_sections.dart';

/// Centralized, editable data source for Day 2 portfolio sections:
/// Skills, Education, Projects, and Contact.
///
/// Replace placeholder values below with your actual academic, project,
/// and contact details without modifying screen widgets.
abstract final class PortfolioData {
  // ---------------------------------------------------------------------------
  // SKILLS
  // ---------------------------------------------------------------------------
  static const List<SkillGroup> skillGroups = <SkillGroup>[
    SkillGroup(
      title: 'Mobile App Development',
      subtitle: 'Primary stack for cross-platform Android and iOS interfaces.',
      skills: <SkillItem>[
        SkillItem(
          name: 'Flutter',
          category: 'UI Framework',
          summary: 'Declarative widgets, responsive layouts & navigation.',
          icon: Icons.flutter_dash_rounded,
        ),
        SkillItem(
          name: 'Dart',
          category: 'Language',
          summary: 'Null-safe architecture, async flows & clean models.',
          icon: Icons.code_rounded,
        ),
      ],
    ),
    SkillGroup(
      title: 'Programming Languages',
      subtitle:
          'Core languages practiced across coursework and problem solving.',
      skills: <SkillItem>[
        SkillItem(
          name: 'Python',
          category: 'General Purpose',
          summary: 'Scripting, automation & algorithmic fundamentals.',
          icon: Icons.terminal_rounded,
        ),
        SkillItem(
          name: 'C++',
          category: 'Systems & DSA',
          summary: 'Memory awareness, data structures & core algorithms.',
          icon: Icons.memory_rounded,
        ),
        SkillItem(
          name: 'Java',
          category: 'Object-Oriented',
          summary: 'Class design, interfaces & structured software logic.',
          icon: Icons.developer_board_rounded,
        ),
      ],
    ),
    SkillGroup(
      title: 'Version Control & Collaboration',
      subtitle: 'Source management and collaborative engineering workflow.',
      skills: <SkillItem>[
        SkillItem(
          name: 'Git & GitHub',
          category: 'Workflow',
          summary: 'Commit hygiene, branching, pull requests & code hosting.',
          icon: Icons.hub_outlined,
        ),
      ],
    ),
  ];

  // ---------------------------------------------------------------------------
  // EDUCATION
  // ---------------------------------------------------------------------------
  // Optional: Add confirmed startingYear and graduationYear strings when ready.
  static final EducationRecord education = EducationRecord(
    degreeProgram: StudentProfileData.current.degreeProgram,
    university: StudentProfileData.current.university,
    startingYear: null,
    graduationYear: null,
    academicStatus: StudentProfileData.current.academicStatus,
    academicFocusNote: 'Academic record reflects confirmed graduation details; optional start and graduation years can be added in portfolio_data.dart.',
  );

  static List<EducationMilestone> get educationTimeline => <EducationMilestone>[
    EducationMilestone(
      periodLabel: education.startingYear ?? 'Enrollment',
      title: 'Program Admission',
      detail:
          'Enrolled in ${education.degreeProgram} at ${education.university}.',
      icon: Icons.flag_outlined,
      isCurrent: false,
    ),
    EducationMilestone(
      periodLabel: education.graduationYear ?? 'Completed',
      title: 'Degree Completed',
      detail:
          'Completed ${education.degreeProgram} at ${education.university}.',
      icon: Icons.workspace_premium_outlined,
      isCurrent: false,
    ),
    EducationMilestone(
      periodLabel: education.academicStatus,
      title: 'Current Standing',
      detail: 'Computer Science graduate focusing on Flutter mobile application development.',
      icon: Icons.school_outlined,
      isCurrent: true,
    ),
  ];

  // ---------------------------------------------------------------------------
  // PROJECTS (Minimum 3 required)
  // ---------------------------------------------------------------------------
  // TODO: Add verified project details and GitHub repository URLs when ready.
  static const List<ProjectItem> projects = <ProjectItem>[
    ProjectItem(
      title: 'Student Profile Mobile Application',
      categoryLabel: 'Internship Assignment',
      description: 'Multi-screen Flutter portfolio application built for the Devixo Solutions internship, featuring custom typography, midnight navy & ivory theming, and responsive layouts.',
      technologies: <String>['Flutter', 'Dart', 'Material 3', 'Git'],
      icon: Icons.smartphone_rounded,
      imageAssetPath: 'assets/icons/app_mark.png',
      githubUrl: null,
      isPlaceholder: false,
    ),
    ProjectItem(
      title: 'Mobile Application Project II',
      categoryLabel: 'Upcoming Entry',
      description: 'Project summary and key implementation highlights can be added in portfolio_data.dart once finalized.',
      technologies: <String>['Flutter', 'Dart', 'Git & GitHub'],
      icon: Icons.layers_outlined,
      githubUrl: null,
      isPlaceholder: true,
    ),
    ProjectItem(
      title: 'Software Development Project III',
      categoryLabel: 'Upcoming Entry',
      description: 'Coursework or personal software project details can be added in portfolio_data.dart when available.',
      technologies: <String>['Python', 'C++', 'Java'],
      icon: Icons.integration_instructions_outlined,
      githubUrl: null,
      isPlaceholder: true,
    ),
  ];

  // ---------------------------------------------------------------------------
  // CONTACT
  // ---------------------------------------------------------------------------
  // TODO: Replace null actionUri values and labels with confirmed contact details.
  static List<ContactItem> get contacts => <ContactItem>[
    const ContactItem(
      label: 'Email',
      displayValue: 'Not provided yet',
      icon: Icons.mail_outline_rounded,
      actionUri: null,
      helperLabel: 'Add email address in portfolio_data.dart',
    ),
    const ContactItem(
      label: 'Phone',
      displayValue: 'Not provided yet',
      icon: Icons.phone_outlined,
      actionUri: null,
      helperLabel: 'Add phone number in portfolio_data.dart',
    ),
    ContactItem(
      label: 'Location',
      displayValue: StudentProfileData.current.location,
      icon: Icons.location_on_outlined,
      actionUri: null,
      helperLabel: 'Confirmed location',
    ),
    const ContactItem(
      label: 'GitHub',
      displayValue: ' github.com/Nidafatima0610 ',
      icon: Icons.code_rounded,
      actionUri:
          ' https://github.com/Nidafatima0610/Student-profile-application ',
      helperLabel: ' View GitHub repository',
    ),
    const ContactItem(
      label: 'LinkedIn',
      displayValue: ' linkedin.com/in/nida-fatima-056357362',
      icon: Icons.work_outline_rounded,
      actionUri: ' https://linkedin.com/in/nida-fatima-056357362 ',
      helperLabel: ' View LinkedIn profile',
    ),
    const ContactItem(
      label: 'Portfolio',
      displayValue: 'nidafatima-portfolio.netlify.app',
      icon: Icons.language_rounded,
      actionUri: 'https://nidafatima-portfolio.netlify.app/',
      helperLabel: 'Visit personal portfolio',
    ),
  ];
}
