# News App

Modern Flutter news app with clean architecture (data/domain/presentation), Provider for state, get_it for DI, Dio + Pretty logger + retry, Hive for wishlist/offline, themed UI (light/dark), native splash, and app icon.

## Tech Stack
- Flutter 3.32.8 (Dart 3.8.1)
- State: Provider (+ Selectors)
- DI: get_it
- Network: Dio, PrettyDioLogger, dio_smart_retry
- Storage: Hive / hive_flutter
- Images: cached_network_image + shimmer
- Connectivity: connectivity_plus
- Sharing/Links: share_plus, url_launcher

## Setup
1. Install Flutter and Java
   - Flutter (stable): `flutter --version`
   - Java JDK 17+ recommended: `java -version`
2. Get packages
   ```bash
   flutter pub get
   ```
3. Configure API Key (NewsAPI.org)
   - Get a free key from NewsAPI.org and pass it at run time: `flutter run --dart-define=NEWS_API_KEY=YOUR_KEY`
4. Generate app icon and splash (using external YAML)
   ```bash
   dart run flutter_launcher_icons
   dart run flutter_native_splash:create --path=flutter_native_splash.yaml
   ```
5. Run
   ```bash
   flutter run --dart-define=NEWS_API_KEY=YOUR_KEY
   ```

## Features
- Top headlines with shimmer skeletons while loading
- Wishlist with Hive persistence (offline fallback when no internet)
- Details screen with hero image, share, open in browser
- Light/Dark mode with animated toggle and proper status bar styling
- Connectivity banner when offline

## Architecture
- `features/news/`
  - `data/`: models, remote data source (Dio), repository implementation
  - `domain/`: entities, repository interface, use cases
  - `presentation/`: controllers (providers), screens, widgets
- `core/`
  - `di/`: get_it registrations (`injector.dart`)
  - `network/`: Dio client, NetworkInfo
  - `utils/`: theming, date formatting
  - `widgets/`: common widgets (theme toggle)

## Error Handling
- Data source parses server error body to extract messages
- Repository maps timeouts/connection errors to friendly messages
- Providers surface `Failure.message` to UI

## Offline Strategy
- If offline, Home shows Wishlist items; empty state shows a no-connection illustration

## Scripts
```bash
flutter clean && flutter pub get
dart run flutter_native_splash:create --path=flutter_native_splash.yaml
dart run flutter_launcher_icons
flutter run
```

## Testing
- Widget test scaffold in `test/widget_test.dart`
- Recommended: add unit tests for repositories/use cases and widget tests for states (loading/error/empty)

# news_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
