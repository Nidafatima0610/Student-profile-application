# Screenshot Evidence Directory

Place **real** Android device or emulator screenshots in this folder before final submission and PDF export. Do not add fabricated mockups.

## Required Captures

1. `01_splash_screen.png` — Splash Screen (`SplashScreen`)
2. `02_home_screen.png` — Home Screen (`HomeScreen`)
3. `03_student_profile.png` — Student Profile (`StudentProfileScreen`)
4. `04_skills_screen.png` — Skills (`SkillsScreen`)
5. `05_education_screen.png` — Education (`EducationScreen`)
6. `06_projects_screen.png` — Projects (`ProjectsScreen`)
7. `07_contact_screen.png` — Contact (`ContactScreen`)
8. `08_navigation_flow.png` — Navigation demonstration (or a short screen recording / collage showing navigation between Home and sections)

## How to Capture Screenshots on Your Android Phone

1. Personalize your details in `lib/data/student_profile_data.dart` and `lib/data/portfolio_data.dart`, then rebuild the APK if updated:
   ```powershell
   flutter build apk --debug
   ```
2. Locate the APK at:
   `build\app\outputs\flutter-apk\app-debug.apk`
3. Transfer `app-debug.apk` to your Android phone (USB cable, Google Drive, or `adb install build\app\outputs\flutter-apk\app-debug.apk` with USB Debugging enabled) and install it (allow "Install unknown apps" if prompted).
4. Open **DevFolio** on your phone and capture each screen using your phone's screenshot shortcut (**Power + Volume Down**).
5. Copy the captured `.png` files from your phone (`Pictures/Screenshots`) into `evidence/screenshots/` and rename them to match the list above (`01_splash_screen.png` through `08_navigation_flow.png`).
