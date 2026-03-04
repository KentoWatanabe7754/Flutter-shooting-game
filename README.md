# Flutter Shooting Game

A vertical scrolling shooting game built with Flutter, Flame, and Riverpod.
This project follows **Clean Architecture** and **MVVM** pattern.

## Features
- **Player Movement**: Drag to move.
- **Shooting**: Tap to fire bullets.
- **Enemies**: Randomly spawning enemies.
- **Scoring**: Points for destroying enemies.
- **Persistence**: High score saved locally (Shared Preferences).
- **Architecture**: Strict separation of concerns (Domain, Data, Presentation).

## Technology Stack
- **Framework**: Flutter (Dart)
- **Game Engine**: [Flame](https://pub.dev/packages/flame)
- **State Management**: [Riverpod](https://pub.dev/packages/flutter_riverpod)
- **Immutability**: [Freezed](https://pub.dev/packages/freezed)
- **Local Storage**: [Shared Preferences](https://pub.dev/packages/shared_preferences)
- **Code Generation**: [build_runner](https://pub.dev/packages/build_runner)

## Architecture
The project is divided into 3 layers:

1.  **Presentation Layer**:
    -   `GamePage`: UI/View.
    -   `GameViewModel`: Business Logic Holder (MVVM).
    -   `ShootingGame` (Flame): The Game Engine "View".
2.  **Domain Layer** (Pure Dart):
    -   `Score` Entity.
    -   `ScoreRepository` Interface.
    -   `UseCases` (GetHighScore, SaveHighScore).
3.  **Data Layer**:
    -   `ScoreRepositoryImpl`: Implementation.
    -   `ScoreLocalDataSource`: Data Access.

## Setup & Run

1.  **Prerequisites**:
    -   Flutter SDK installed.
    -   Git installed.

2.  **Installation**:
    ```bash
    flutter pub get
    flutter pub run build_runner build --delete-conflicting-outputs
    ```

3.  **Run**:
    ```bash
    flutter run
    ```
