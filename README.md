# Hackston LMS

[![License: BSD-3-Clause](https://img.shields.io/badge/License-BSD%203--Clause-blue.svg)](LICENSE)
[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%3E%3D3.0.0%20%3C4.0.0-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Firebase](https://img.shields.io/badge/Firebase-Auth%20%7C%20Firestore%20%7C%20Storage-FFCA28?logo=firebase&logoColor=black)](https://firebase.google.com)

A cross-platform Learning Management System built with **Flutter** and **Firebase**, featuring a dark glassmorphic UI, course & video lesson delivery, real-time Firestore reviews, and Firebase Authentication.

---

## Features

- **Authentication (`AuthViewModel`):** Email/password sign-in, registration, password reset, and Google Sign-In powered by `firebase_auth` and `google_sign_in`, managed with `provider`.
- **Courses & Lessons:** Browse recommended courses (`CourseService`) with lesson breakdowns, durations, categories, ratings, and student counts backed by Cloud Firestore (`courses` collection).
- **Video Playback:** Dedicated video library (`VideoService`, `videos` collection) and lesson playback using `video_player` and `chewie`.
- **Real-Time Reviews:** Per-course and per-video reviews (`ReviewService`) streamed live from Firestore subcollections (`courses/{id}/reviews` and `videos/{id}/reviews`), enforcing one review per user per item.
- **Lazy-Loaded Navigation Shell:** 4-tab dark glassmorphic navigation (`Home`, `Explore`, `My Learning`, `Profile`) via `MainShell` and `GlassNavBar`, deferring tab initialization until visited.
- **Multi-Platform Targets:** Configured for Android, iOS, Web, macOS, Linux, and Windows.

---

## Project Structure

```text
.
├── lib/
│   ├── main.dart                  # App entry point, Firebase init, Provider setup
│   ├── env.dart                   # Compile-time environment config (--dart-define)
│   ├── firebase_options.dart      # FlutterFire platform configuration
│   ├── core/
│   │   ├── app_theme.dart         # Dark theme & design tokens
│   │   └── glass_widgets.dart     # Reusable glassmorphic UI components
│   ├── models/
│   │   ├── course.dart            # Course & Lesson models
│   │   ├── video.dart             # Video model
│   │   └── review.dart            # Review model
│   ├── services/
│   │   ├── course_service.dart    # Firestore course queries (bounded limits)
│   │   ├── video_service.dart     # Firestore video queries (bounded limits)
│   │   └── review_service.dart    # Firestore review CRUD & streams
│   ├── viewmodels/
│   │   └── auth_viewmodel.dart    # Auth state & FirebaseAuth / GoogleSignIn flows
│   ├── views/
│   │   ├── auth/                  # Login, signup, and forgot-password screens
│   │   ├── course/                # Course detail and reviews screens
│   │   ├── explore/               # Course discovery screen
│   │   ├── home/                  # Home dashboard and MainShell navigation
│   │   ├── my_learning/           # Enrolled learning view
│   │   ├── profile/               # User profile view
│   │   └── video/                 # Chewie/video_player playback screen
│   └── studies/                   # Legacy LMS REST study & reference modules
├── test/                          # Unit and widget tests
├── android/                       # Android Gradle project, manifest & Fastlane config
├── ios/                           # iOS Xcode project & Podfile
├── web/                           # Flutter web entry point & PWA manifest
├── macos/                         # macOS desktop runner
├── linux/                         # Linux desktop runner
├── windows/                       # Windows desktop runner
└── .github/
    ├── dependabot.yml             # Automated monthly dependency updates
    └── workflows/                 # CI builds, tests, releases & Scorecards analysis
```

---

## Prerequisites

- **Flutter SDK** (Dart SDK `>=3.0.0 <4.0.0`, see `pubspec.yaml`)
- **Firebase Project** with Authentication (Email/Password and Google Sign-In) and Cloud Firestore enabled
- Platform toolchains as needed:
  - **Android:** JDK 17+ and Android SDK
  - **iOS / macOS:** Xcode & CocoaPods (macOS only)
  - **Web:** Chrome or any modern browser

---

## Getting Started

1. **Clone the repository:**
   ```bash
   git clone https://github.com/Zektopic/LMS-Hasthiya-IT-Team-Hackstone.git
   cd LMS-Hasthiya-IT-Team-Hackstone
   ```

2. **Install Flutter dependencies:**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase (for your own Firebase project):**
   ```bash
   flutterfire configure
   ```
   Ensure Firestore Security Rules and Firebase Auth providers are configured in the Firebase Console.

4. **Configure optional REST API endpoint (for `lib/studies/lms`):**
   Copy `.env.example` as a reference and pass `LMS_BASE_URL` at build/run time via `--dart-define`:
   ```bash
   flutter run --dart-define=LMS_BASE_URL=https://your-api-url.com
   ```
   If omitted, `Env.lmsBaseUrl` defaults to `https://localhost:5000`.

5. **Run the application:**
   ```bash
   flutter run
   ```

---

## Testing & Verification

Run static analysis and the Flutter test suite locally:

```bash
flutter analyze
flutter test
```

Tests live under `test/` and cover models (`review_test.dart`, `video_test.dart`), services (`course_service_test.dart`, `video_service_test.dart`), and widgets (`widget_test.dart`, `verify_glass_button_test.dart`).

---

## CI/CD & Security

- **Android Hardening:** `android/app/src/main/AndroidManifest.xml` disables ADB backups (`android:allowBackup="false"`) and cleartext HTTP traffic (`android:usesCleartextTraffic="false"`), backed by `android/app/src/main/res/xml/network_security_config.xml`.
- **Release Signing:** Configure `android/key.properties` (ignored by Git) with your upload keystore credentials before building Play Store releases; `android/app/build.gradle` falls back to debug signing when no release keystore is present.
- **Automated Checks:** GitHub Actions workflows run multi-platform builds (`build.yml`), tests (`test.yml`), releases (`release.yml`), and OpenSSF Scorecards supply-chain checks (`scorecards-analysis.yml`) with least-privilege token permissions.
- **Dependency Management:** Dependabot (`.github/dependabot.yml`) monitors `pub`, `bundler` (`/android`), and `github-actions` dependencies.
- **Vulnerability Reporting:** See [`SECURITY.md`](SECURITY.md) for supported versions and private vulnerability reporting. Do not open public issues for security vulnerabilities.

---

## Contributing

Issues and pull requests are welcome. Please keep changes focused, include relevant tests where applicable, and avoid committing secrets, keystores, or build artifacts.

---

## License

This project is licensed under the **BSD 3-Clause License**. See [`LICENSE`](LICENSE) for details.
