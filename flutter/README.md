# Employee Directory App

A modern, high-performance Flutter application for managing and viewing an employee directory. The app features a premium glassmorphic UI, robust state management, and follows Clean Architecture principles for maximum scalability and maintainability.

## ✨ Features

*   **Modern UI/UX**: Premium aesthetic featuring glassmorphism (frosted glass effects), a deep gradient background, and the beautiful "Sora" typography.
*   **Interactive Summary Banner**: Quickly filter the employee list by tapping on "Total", "Flagged", or "Unflagged" summary cards.
*   **Performance Optimized**: Uses `RepaintBoundary` and efficient `ListView.builder` implementation to maintain smooth 60/120 FPS scrolling even with complex UI effects.
*   **Robust Error Handling**: Built-in visual states for Loading, Empty, Network Errors, and Server Errors.

## 🏗️ Architecture & Tech Stack

This project strictly adheres to **Clean Architecture**, dividing the codebase into distinct layers:

1.  **Presentation Layer** (`lib/presentation/`): 
    *   **State Management**: Powered by `flutter_bloc` and `equatable`.
    *   **UI Components**: Stateful and Stateless widgets with advanced styling (e.g., `BackdropFilter` for glassmorphism).
2.  **Domain Layer** (`lib/domain/`): 
    *   Contains business logic, Entities (`Employee`), and Use Cases (`GetEmployeesUseCase`).
3.  **Data Layer** (`lib/data/`): 
    *   **Networking**: REST API communication handled via the `dio` package.
    *   Repositories and Data Sources mapping JSON data to domain entities.
4.  **Core Layer** (`lib/core/`):
    *   Shared utilities, custom exceptions, and cross-cutting concerns.

### Key Packages Used
*   `flutter_bloc`: ^9.1.1 (State Management)
*   `dio`: ^5.9.2 (HTTP Networking)
*   `equatable`: ^2.0.8 (Value equality for Bloc states)
*   `google_fonts`: ^8.1.0 (Dynamic typography loading)

## 🚀 Getting Started

### Prerequisites
*   [Flutter SDK](https://docs.flutter.dev/get-started/install) (Version 3.10.7 or higher)
*   Dart SDK

### Installation

1. Clone the repository and navigate to the project directory:
   ```bash
   cd flutter
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the application:
   ```bash
   flutter run
   ```

## 📂 Project Structure

```text
lib/
├── core/
│   └── error/              # Custom exceptions and failures
├── data/
│   ├── datasources/        # Remote/Local data fetching (Dio)
│   ├── models/             # Data Transfer Objects (DTOs)
│   └── repositories/       # Repository implementations
├── domain/
│   ├── entities/           # Core business objects (Employee)
│   ├── repositories/       # Interfaces for data layer
│   └── usecases/           # Business logic execution
├── presentation/
│   ├── bloc/               # EmployeeBloc, Events, and States
│   ├── pages/              # Screens (EmployeeListPage)
│   └── widgets/            # Reusable UI components (EmployeeListItem)
└── main.dart               # App entry point and Dependency Injection
```

## 🎨 Design Highlights

*   **Glassmorphism**: Achieved using Flutter's `BackdropFilter` with `ImageFilter.blur` layered over semi-transparent white containers and a rich gradient `Scaffold` background.
*   **Typography**: The app globally implements the `Sora` font via `google_fonts` for a geometric, modern, and readable "fintech" style aesthetic.
*   **Feedback**: Visual cues like highlight backgrounds and borders are used to denote active filter states on the summary banner.
