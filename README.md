# Layan+

Layan+ is a Flutter app for children's reading and learning: an illustrated story library with narration that turns pages in sync with the audio, quizzes and games, and a parent-managed subscription. Runs on Android and iOS in Arabic and English.

> **Screenshots:** add 4-6 images under `docs/screenshots/` and the table in the Screenshots section will render. See that section for the filenames.

## What it does

- Onboarding and account sign-up / sign-in, including Google Sign-In.
- Multiple child profiles under one parent account, with a profile picker on launch.
- Parent dashboard to add and manage children, behind a PIN gate.
- Stories library with a reader: page-by-page reading with swipe or tap navigation, narration audio that advances pages as it plays, locked pages for content outside the subscription, and per-story quizzes.
- Podcast, printables and adventures content sections.
- Learning games: quizzes, trivia, challenge arena and a wheel of luck.
- Subscription plans, plan details, checkout, and payment receipt upload.

## Screenshots

| Home | Story reader | Quiz | Subscription |
| --- | --- | --- | --- |
| ![Home](docs/screenshots/home.png) | ![Story reader](docs/screenshots/story-reader.png) | ![Quiz](docs/screenshots/quiz.png) | ![Subscription](docs/screenshots/subscription.png) |

## Stack

- Flutter and Dart: 305 Dart files, about 44k lines.
- State management: `flutter_bloc` (Cubit per feature).
- Navigation: `go_router`.
- Networking: `dio` with an auth interceptor, a retry interceptor and a connectivity check, behind a single network wrapper. `requests_inspector` in debug builds.
- Storage: `get_storage`.
- Backend: Firebase Auth, Analytics and Crashlytics, plus Google Sign-In.
- Media: `just_audio` and `audioplayers` for narration, `cached_network_image` for page artwork.
- UI: `flutter_screenutil` for responsive sizing, `google_fonts`, custom theme.
- Localization: `flutter_localizations` with gen-l10n, Arabic and English ARB files, RTL layout.
- Release tooling: Shorebird over-the-air code push (`shorebird_code_push` plus `shorebird.yaml`).
- Other: `flutter_local_notifications`, `connectivity_plus`, `image_picker`, `screen_security`, `json_serializable` / `build_runner`.

## Engineering notes

**Audio-synced page turns.** The story reader is a `PageView` driven by a `PageController` from a Cubit, so pages can be turned by the user or by the app. The narration position stream is mapped to page ranges (`AudioMapper`), and when playback crosses into the next range the Cubit moves the reader forward. Turns triggered by audio are debounced so a seek does not fire two turns, and a user swipe deliberately does not seek the audio, so browsing pages never disturbs the narration.

**Parallel image preloading.** Before the reader opens, the unique image URLs for the story are fetched in parallel and the completion count is emitted as state, which drives the loading bar. Pages then resolve from the in-memory cache, so a page turn has no blank frame.

**Token-gated content images.** Story artwork is not public: `ProtectedImageLoader` fetches each image through Dio with the auth token and reports back one of success, subscription required, or error. Pages outside the subscription render as locked and route to the subscription flow.

**Subscription and receipt upload.** Plan list, current subscription and plan details are separate repositories; checkout posts the payment receipt as multipart form data (`FormData` plus `MultipartFile`) to the backend and refreshes the subscription state.

**Localization.** All user-facing strings come from `app_en.arb` and `app_ar.arb` under `lib/core/lang`, so Arabic and English are generated localizations rather than inline strings, and the layout follows the locale direction.

**Screenshot protection.** `screen_security` blocks screenshots and screen recording of app content on supported platforms.

## Project structure

```
lib/
  core/
    network/      Dio setup, interceptors, endpoints, network wrapper
    routing/      go_router configuration
    lang/         app_en.arb, app_ar.arb, generated localizations
    services/     protected image loading, user data
    theme/        colors, text styles
    widgets/      shared widgets
    utils/        cache helper, token utility
  features/
    auth/         login, sign up, forgot password, refresh token, switch to child
    children/     child profiles
    parent_dashboard/
    profile_selection_screen/
    home_page/, layout/, on_boarding/, splash_screen/
    stories/, story_details_screen/, story_reader_screen/   (reader, audio mapper, quiz overlay)
    podcast/, printables_screen/, adventures_screen/
    quiz_screen/, quiz_selection_screen/, quiz_result_view/, trivia/, challenge_arena/, wheel_of_luck/
    subscription_plan_page/, check_out/
    pin_entry_view/
```

Each feature keeps its own `view`, `view_model`, `repo` and `model` folders.

## Getting started

Requirements: Flutter with Dart SDK `^3.10.7`, an Android or iOS toolchain, and a Firebase project.

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # json_serializable models
flutter gen-l10n                                           # localizations
```

Firebase: the repository ships `android/app/google-services.json` and `lib/firebase_options.dart` for the app's own Firebase project. To run it against your own project, replace those files with your config (`flutterfire configure`) or point them at a test project.

Backend: the API base URL is defined in `lib/core/network/api_constances.dart`. The app expects that backend to be reachable for sign-in, content and subscriptions.

```bash
flutter run
```

Shorebird: `shorebird.yaml` carries the app id used for over-the-air patches. Replace or remove it if you build your own fork.

## Testing

The repository currently contains only the default `test/widget_test.dart`. There is no unit or widget test coverage yet, and no CI pipeline.

## Limitations

- Not offline-first: content, auth and subscriptions need the backend.
- Receipt upload depends on the backend's receipt endpoint.
- The checked-in Firebase config belongs to the app's own project, so a fork has to supply its own..
