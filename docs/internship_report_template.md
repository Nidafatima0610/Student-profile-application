# Internship Task Report — Student Profile Mobile Application

> **Instructions before generating final PDF:**
> Replace every `[PLACEHOLDER]` field below with your verified student details, capture real screenshots into `evidence/screenshots/`, verify image links render properly, and export this document to PDF (e.g., via VS Code Markdown PDF, Pandoc, or print-to-PDF).

---

## 1. Title Page

- **Report Title**: Task 01 — Student Profile Mobile Application (`DevFolio`)
- **Internship Organization**: Devixo Solutions
- **Internship Domain**: App Development
- **Submitted By**: `[PLACEHOLDER: Student Full Name]`
- **Institute / University**: `[PLACEHOLDER: University / Institute Name]`
- **Degree & Semester**: `[PLACEHOLDER: Degree Program]` — `[PLACEHOLDER: Current Semester]`
- **Submission Date**: `[PLACEHOLDER: Submission Date]`

---

## 2. Student Information

| Field | Details |
| :--- | :--- |
| **Full Name** | `[PLACEHOLDER: Student Full Name]` |
| **University / Institute** | `[PLACEHOLDER: University / Institute Name]` |
| **Degree Program** | `[PLACEHOLDER: Degree Program]` |
| **Starting Year** | `[PLACEHOLDER: Starting Year]` |
| **Expected Graduation** | `[PLACEHOLDER: Expected Graduation Year]` |
| **Current Semester** | `[PLACEHOLDER: Current Semester]` |
| **Location** | `[PLACEHOLDER: City, Country]` |
| **Email** | `[PLACEHOLDER: Student Email Address]` |
| **Phone** | `[PLACEHOLDER: Student Phone Number]` |
| **GitHub** | `[PLACEHOLDER: GitHub Profile URL]` |
| **LinkedIn** | `[PLACEHOLDER: LinkedIn Profile URL]` |
| **Portfolio** | `[PLACEHOLDER: Portfolio Website URL]` |

---

## 3. Internship Organization

**Devixo Solutions** — Industry internship program focused on structured mobile engineering practices, clean architecture, responsive UI/UX implementation, and GitHub workflow discipline.

---

## 4. Internship Domain

**App Development** (Cross-platform mobile engineering using Flutter and Dart).

---

## 5. Task 01 — Student Profile Mobile Application

Design and develop a polished, multi-screen **Student Profile Mobile Application** structured like a modern developer portfolio rather than a basic static profile form.

---

## 6. Project Objective

- Establish a clean, scalable Flutter project architecture separating UI widgets, theme/routing, data models, and centralized profile content.
- Deliver a refined visual identity (**Midnight Navy**, **Warm Ivory**, **Champagne Gold**, and **Subtle Teal**) paired with bundled **Playfair Display** and **Plus Jakarta Sans** typography.
- Implement six navigable portfolio sections (**Home**, **Student Profile**, **Skills**, **Education**, **Projects**, **Contact**) preceded by an animated **Splash Screen**.
- Ensure responsiveness across small (`320x568`), standard (`390x844`), and large (`800x1280`) Android screens with zero layout overflow.
- Validate interactive external links safely with `url_launcher`.

---

## 7. Technologies Used

- **Framework & SDK**: Flutter `3.47.1` (Stable) · Dart `3.13.1`
- **Design System**: Material 3 (`ThemeData`), custom typography (`PlayfairDisplay`, `PlusJakartaSans` under OFL)
- **Packages**: `cupertino_icons: ^1.0.8`, `url_launcher: ^6.3.3`, `flutter_lints: ^6.0.0`
- **Android Toolchain**: Android SDK `37.0.0`, Java `21.0.8`
- **Version Control**: Git and GitHub

---

## 8. Features and Implemented Sections

1. **Splash Screen (`SplashScreen`)**: Branded Midnight Navy launch screen with `AppBrandMark`, entrance animations, asset precaching, determinate champagne progress bar, and automatic navigation to Home.
2. **Home Screen (`HomeScreen`)**: Branded header, `ProfileHeroCard`, responsive `Academic & Track Snapshot` cards, and data-driven navigation tiles for all portfolio sections.
3. **Student Profile Screen (`StudentProfileScreen`)**: Hero-linked portrait banner, structured personal/institute metadata rows, and wrapping short biography.
4. **Skills Screen (`SkillsScreen`)**: Categorized cards and summary chips covering **Flutter**, **Dart**, **Python**, **C++**, **Java**, and **Git & GitHub** without fabricated percentage bars.
5. **Education Screen (`EducationScreen`)**: Program overview card paired with a vertical `EducationTimelineTile` progression view.
6. **Projects Screen (`ProjectsScreen`)**: Three structured project showcase cards (`Student Profile Mobile Application` plus two `[PLACEHOLDER]` project slots) with technology chips and GitHub actions.
7. **Contact Screen (`ContactScreen`)**: Interactive contact cards (`Email`, `Phone`, `Location`, `GitHub`, `LinkedIn`, `Portfolio`) guarded by `LinkLauncher` to launch valid external intents and safely block placeholder URIs.

---

## 9. UI Screenshots

> Capture real screenshots on an Android device/emulator and save them under `evidence/screenshots/`.

- **Splash Screen**: `../evidence/screenshots/01_splash_screen.png`
- **Home Screen**: `../evidence/screenshots/02_home_screen.png`
- **Student Profile**: `../evidence/screenshots/03_student_profile.png`
- **Skills Screen**: `../evidence/screenshots/04_skills_screen.png`
- **Education Screen**: `../evidence/screenshots/05_education_screen.png`
- **Projects Screen**: `../evidence/screenshots/06_projects_screen.png`
- **Contact Screen**: `../evidence/screenshots/07_contact_screen.png`
- **Navigation Demonstration**: `../evidence/screenshots/08_navigation_flow.png`

---

## 10. Important Code & Architecture Overview

- **`lib/main.dart` & `lib/app/`**: Entry point (`StudentProfileApp`), Material 3 theme (`AppTheme` / `AppColors` / `AppTypography`), and centralized `AppRoutes.onGenerateRoute` with fade + slide transitions.
- **`lib/models/` & `lib/data/`**: Immutable models (`StudentProfile`, `PortfolioNavItem`, `SkillGroup`, `SkillItem`, `EducationRecord`, `EducationMilestone`, `ProjectItem`, `ContactItem`) decoupled from UI screens via `StudentProfileData` and `PortfolioData`.
- **`lib/utils/`**: Spacing tokens (`AppSpacing`), responsive breakpoints and content constraints (`ResponsiveLayout` / `ResponsiveContentContainer`), and validated external launching (`LinkLauncher`).
- **`lib/widgets/`**: Reusable UI components (`AppSurfaceCard`, `SectionHeader`, `PortfolioNavigationTile`, `ProfileAvatar`, `ProfileHeroCard`, `ProfileInfoRow`, `SkillCard`, `EducationTimelineTile`, `ProjectCard`, `ContactCard`).

---

## 11. Testing & Build Results

- **Static Analysis (`flutter analyze`)**: Passed with `0` issues (`No issues found!`).
- **Automated Widget & Responsive Tests (`flutter test`)**: `25 / 25` test cases passed (`All tests passed!`), covering:
  - Splash screen branding and automatic route transition to Home.
  - Navigation between Home and Student Profile, Skills, Education, Projects, and Contact.
  - `LinkLauncher` validation for placeholder vs. valid `https`, `mailto`, and `tel` URIs.
  - Zero-overflow layout and scrolling verification at `320x568`, `390x844`, and `800x1280` with `1.2x` text scaling.
- **Android APK Build (`flutter build apk --debug`)**: Debug APK compiled at `build/app/outputs/flutter-apk/app-debug.apk`.
- **On-Device Execution**: `[PLACEHOLDER: Update after running on your Android phone and capturing screenshots.]`

---

## 12. Conclusion

The **DevFolio** Student Profile Mobile Application fulfills all Week 1 design, architectural, functional, and responsive requirements for Task 01 of the Devixo Solutions App Development Internship, delivering a clean, maintainable Flutter codebase ready for personalization and evaluation.

---

## 13. GitHub Repository Link

- **Configured Remote (`origin`)**: `https://github.com/Nidafatima0610/Student-profile-application.git`
- `[PLACEHOLDER: Confirm final pushed branch/URL before submission.]`
