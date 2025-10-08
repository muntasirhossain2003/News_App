# News App (dio_practice)

A Flutter news reader demo application that fetches stories, shows lists of "Top", "New", and "Best" stories, and displays story details. This repository was used to practice networking with Dio, local persistence, and a feature-organized Flutter project structure.

## Key Features

- Browse Top, New, and Best stories
- View story details and open links
- Simple local persistence (database service) for caching
- Clean folder structure with feature modules

## Getting started (quick)

Prerequisites:

- Flutter SDK (stable) installed and on your PATH
- For mobile builds: Android Studio / Xcode as needed
- A connected device or emulator

Clone the repo and get packages:

```powershell
git clone <repo-url>
cd "e:\Industrial trainning\News_App"
flutter pub get
```

Run on an attached device or emulator:

```powershell
flutter run
```

Run tests:

```powershell
flutter test
```

## Project structure (important files)

- `lib/main.dart` — App entry point
- `lib/app.dart` — App widget / theming and root setup
- `lib/core/services/api_service.dart` — Networking (Dio) and API calls
- `lib/core/services/database_service.dart` — Local persistence
- `lib/core/models/story_model.dart` — Story data model (with generated g.dart)
- `lib/core/providers/story_provider.dart` — State/provider for fetching stories
- `lib/core/router/router.dart` — App routing
- `lib/features/*/screens/` — Feature screens (top, new, best, details)
- `lib/features/shared/widgets/story_card.dart` — Reusable story card

This codebase groups related UI and logic by feature which keeps components small and focused.

## Development notes

- Networking: the app uses Dio for HTTP requests. See `api_service.dart` for endpoints and request handling.
- Persistence: `database_service.dart` provides a small local cache which helps offline or faster reloads.
- Generated code: `story_model.g.dart` was generated (likely via `build_runner`) from `story_model.dart`. If you change the model, regenerate with:

```powershell
flutter pub run build_runner build --delete-conflicting-outputs
```

- Linting & static analysis: see `analysis_options.yaml`.

## How to extend

- Add new features under `lib/features/` with their own `screens/` and `widgets/` subfolders.
- Add API calls in `lib/core/services/api_service.dart` and expose them through providers.
- Keep models in `lib/core/models/` and use generated serialization where helpful.

## Troubleshooting

- If you see missing generated files, run the `build_runner` command above.
- If dependencies fail to resolve, run `flutter pub get` and ensure your Flutter SDK is up-to-date.
- For Android build errors, run `flutter doctor` and follow suggestions.

## Contribution

This repo is a practice project. Feel free to open issues, suggest improvements, or submit PRs. For larger changes, open an issue first so we can discuss the design.

## License

This project doesn't include a license file. If you plan to open-source it, add a `LICENSE` file (MIT/Apache-2.0 are common choices).
