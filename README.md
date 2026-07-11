# Merge & Chill

**Merge & Chill** is a polished casual merge game built with Flutter. The game is themed around a cozy Indian chai stall: players restock the stall, merge matching chai items, complete customer orders, earn coins, and grow from simple milk to a global chai empire.

This project was built as a portfolio-ready mobile game MVP with clean architecture, BLoC state management, local persistence, custom launch branding, and Play Store release preparation.

## Screenshots

| Splash | Customer Order | Active Board | Full Board | Reward Moment |
| --- | --- | --- | --- | --- |
| ![Splash screen](docs/screenshots/splash-screen.jpeg) | ![Customer order](docs/screenshots/customer-order.jpeg) | ![Active board](docs/screenshots/active-board.jpeg) | ![Filled board](docs/screenshots/filled-board.jpeg) | ![Confetti reward](docs/screenshots/confetti-reward.jpeg) |

## What The Game Does

- Restock the chai stall to add new items to the board.
- Drag identical items onto each other to merge them into higher levels.
- Complete customer orders to earn coins.
- Save progress locally, so the board persists between app launches.
- Celebrate key moments with lightweight confetti effects.
- Progress through a 10-level chai-themed merge chain.

## Merge Progression

1. Milk
2. Chai Cup
3. Kettle
4. Chai Stall
5. Chai Franchise
6. City Chai Chain
7. Desi Tea Brand
8. Premium Tea Lounge
9. India Chai Brand
10. Global Chai Empire

## Key Features

- **Flutter mobile game UI** with a warm chai-inspired visual theme.
- **BLoC architecture** using `flutter_bloc` for all game state changes.
- **Dumb widgets** that render state and dispatch events only.
- **Repository layer** for local save/load logic using `shared_preferences`.
- **6x7 merge board** with draggable item interactions.
- **Customer order loop** that gives players a clear short-term goal.
- **Coin rewards** connected to order completion.
- **Custom confetti animation** built with `CustomPainter`.
- **Responsive board sizing** using `LayoutBuilder`.
- **Custom app icon and splash screen** prepared for Android/iOS.
- **Signed Android App Bundle** support for Play Store release.

## Tech Stack

- Flutter
- Dart
- flutter_bloc
- equatable
- shared_preferences
- google_fonts

## Architecture

The app follows a simple feature-based structure with clear separation between UI, business logic, and data persistence.

```text
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/
│   └── theme/
├── data/
│   ├── models/
│   └── repositories/
├── logic/
│   └── merge_game/
│       ├── merge_game_bloc.dart
│       ├── merge_game_event.dart
│       └── merge_game_state.dart
├── presentation/
│   ├── screens/
│   └── widgets/
└── utils/
```

### State Management

Game state is managed through `MergeGameBloc`.

Examples of events:

- `LoadGameEvent`
- `SpawnItemEvent`
- `MoveItemEvent`
- `MergeItemsEvent`
- `ServeOrderEvent`
- `SaveGameEvent`

Examples of states:

- `GameLoading`
- `GameLoaded`
- `GameBoardFull`
- `GameLoadFailure`

The widgets do not contain merge rules or persistence logic. They only read BLoC state and dispatch events.

## Local Persistence

The board, coins, active customer order, and completed order count are stored locally as JSON through `shared_preferences`.

Persistence is handled by `GameRepository`, so the BLoC does not directly depend on platform storage APIs.

## Branding

The project includes generated launch branding assets:

- App icon source: `assets/branding/app_store_icon_1024.png`
- Play Store icon source: `assets/branding/play_store_icon_512.png`
- Android launcher icons
- iOS AppIcon set
- Android/iOS splash assets

## Getting Started

Install Flutter, then run:

```bash
flutter pub get
flutter run
```

## Run Checks

```bash
flutter analyze
flutter test
```

## Build Android Release

For Play Store upload, build an Android App Bundle:

```bash
flutter build appbundle --release
```

The release bundle is generated at:

```text
build/app/outputs/bundle/release/app-release.aab
```

## Android Signing Note

Release signing is configured through:

```text
android/key.properties
android/app/upload-keystore.jks
```

These files are intentionally ignored by git and should never be committed to a public repository. Keep a private backup, because future Play Store updates require the same upload key.

## Current Status

This is a Week 1 MVP that has grown into a portfolio-ready playable prototype:

- Core merge loop complete
- Customer order loop complete
- Local persistence complete
- Custom visual design complete
- Launch icon and splash screen complete
- Android release bundle setup complete

## Future Improvements

- Add sound effects and haptics.
- Add item discovery book.
- Add shop upgrades using coins.
- Add idle income from higher-level chai businesses.
- Add daily rewards.
- Add analytics and crash reporting before a production launch.
- Add richer custom art assets for each merge level.

## Author

Built by **Vaibhav Agarkar** as a Flutter mobile game portfolio project.
