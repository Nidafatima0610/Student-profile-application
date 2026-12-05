# DevFolio — Student Profile Mobile Application

**Devixo Solutions — App Development Internship**  
**Task 01: Student Profile Mobile Application**

## Project Overview

`DevFolio` is a modular, responsive Flutter mobile application designed as a professional developer portfolio for **Task 01** of the **Devixo Solutions App Development Internship**. Built with Material 3, clean separation between UI and centralized data models, and a cohesive **Midnight Navy, Warm Ivory, Champagne Gold, and Subtle Teal** visual identity, the application presents student identity, technical skills, academic progression, featured projects, and interactive contact channels.

## Features

- **Animated Splash Screen**: Branded Midnight Navy launch screen with custom geometric emblem (`assets/icons/app_mark.png`), `Playfair Display` and `Plus Jakarta Sans` typography, entrance animations, asset precaching, and automatic navigation to the Home screen.
- **Portfolio Home Dashboard**: Hero profile summary card, responsive academic and internship track overview, and data-driven navigation hub across all portfolio sections.
- **Student Profile Screen**: Dedicated view for full name, university/institute, degree program, current semester, location, and short biography.
- **Skills Screen**: Categorized technical skills (**Flutter**, **Dart**, **Python**, **C++**, **Java**, and **Git & GitHub**) presented without fabricated percentage bars.
- **Education Screen**: Structured academic record and vertical milestone timeline (program enrollment, current standing, expected graduation).
- **Projects Showcase**: Three structured project cards with `16:7` header banners, descriptions, technology chips, and safe GitHub repository actions.
- **Contact Screen**: Interactive cards for **Email**, **Phone**, **Location**, **GitHub**, **LinkedIn**, and **Portfolio** powered by `url_launcher` with placeholder/invalid-URI protection.
- **Responsive Design**: Verified across compact (`320x568`), standard (`390x844`), and large (`800x1280`) viewports with `1.2x` text scaling.

## Technologies Used

- **Framework**: Flutter (`3.47.1`, Material 3)
- **Language**: Dart (`3.13.1`, null-safe)
- **Packages**: `cupertino_icons: ^1.0.8`, `url_launcher: ^6.3.3`, `flutter_lints: ^6.0.0`
- **Custom Fonts (OFL Licensed)**: `Playfair Display` and `Plus Jakarta Sans` (bundled in `assets/fonts/`)
- **Tooling**: Android SDK `37.0.0`, Git & GitHub, `flutter_test`

## Project Folder Structure

```text
student_profile_application/
├── android/
├── assets/
│   ├── fonts/
│   │   ├── PlayfairDisplay.ttf
│   │   ├── PlayfairDisplay-OFL.txt
│   │   ├── PlusJakartaSans.ttf
│   │   └── PlusJakartaSans-OFL.txt
│   ├── icons/
│   │   └── app_mark.png
│   └── images/
│       └── student_avatar.png
├── docs/
│   └── internship_report_template.md
├── evidence/
│   └── screenshots/
│       └── README.md
├── lib/
│   ├── app/
│   │   ├── app.dart
│   │   ├── app_routes.dart
│   │   └── app_theme.dart
│   ├── data/
│   │   ├── portfolio_data.dart
│   │   └── student_profile_data.dart
│   ├── models/
│   │   ├── portfolio_sections.dart
│   │   └── student_profile.dart
│   ├── screens/
│   │   ├── contact/contact_screen.dart
│   │   ├── education/education_screen.dart
│   │   ├── home/home_screen.dart
│   │   ├── profile/student_profile_screen.dart
│   │   ├── projects/projects_screen.dart
│   │   ├── skills/skills_screen.dart
│   │   └── splash/splash_screen.dart
│   ├── utils/
│   │   ├── app_spacing.dart
│   │   ├── link_launcher.dart
│   │   └── responsive_layout.dart
│   ├── widgets/
│   │   ├── common/
│   │   ├── portfolio/
│   │   └── profile/
│   └── main.dart
├── test/
│   └── widget_test.dart
└── pubspec.yaml
```

## Setup and Installation

1. **Prerequisites**:
   - Flutter SDK (`3.47.1` or compatible stable release)
   - Dart SDK (`3.13.1`)
   - Android Studio / Android SDK (for Android builds)
2. **Clone or open the repository**:
   ```bash
   git clone https://github.com/Nidafatima0610/Student-profile-application.git
   cd Student-profile-application
   ```
3. **Install dependencies**:
   ```bash
   flutter pub get
   ```
4. **Personalize student data**:
   - Update personal and academic fields in `lib/data/student_profile_data.dart`.
   - Update education dates, project entries/GitHub links, and contact channels in `lib/data/portfolio_data.dart`.
   - Optionally replace `assets/images/student_avatar.png` with your own portrait image.

## How to Run the Application

Run static analysis and tests:
```bash
flutter analyze
flutter test
```

Launch on a connected Android device or emulator:
```bash
flutter run
```

Build a debug Android APK:
```bash
flutter build apk --debug
```

The generated APK is output to:
`build/app/outputs/flutter-apk/app-debug.apk`

## Screenshots

Save real device or emulator captures inside `evidence/screenshots/` using the paths below:

| Screen | Expected Path |
| :--- | :--- |
| Splash Screen | `evidence/screenshots/01_splash_screen.png` |
| Home Screen | `evidence/screenshots/02_home_screen.png` |
| Student Profile | `evidence/screenshots/03_student_profile.png` |
| Skills | `evidence/screenshots/04_skills_screen.png` |
| Education | `evidence/screenshots/05_education_screen.png` |
| Projects | `evidence/screenshots/06_projects_screen.png` |
| Contact | `evidence/screenshots/07_contact_screen.png` |
| Navigation Flow | `evidence/screenshots/08_navigation_flow.png` |

> **Note:** Screenshot files have not been added yet; capture them from a real Android phone or emulator after personalizing the profile data. See [evidence/screenshots/README.md](evidence/screenshots/README.md) for capture instructions.

## GitHub Repository Information

- **Configured Remote (`origin`)**: `https://github.com/Nidafatima0610/Student-profile-application.git`
- **Branch**: `master`
- **Submission Status**: Local changes are staged/ready for review; review `git status` and `git diff` before committing and pushing to `origin`.
