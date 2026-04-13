# Flutter Training Examples

This project contains a collection of Dart and Flutter examples covering various topics from basics to advanced state management and data handling.

## 📖 Table of Contents

### 1. Dart Fundamentals
*   **[dart_examples.dart](lib/dart_examples/dart_examples.dart)**
    *   `var` vs `final` vs `late`.
    *   Data types (`int`, `double`, `String`, `dynamic`).
    *   Functions (Arrow functions, Named parameters).
    *   Asynchronous programming (`Future`, `async/await`).
    *   Iterables and Data Structures (`List`, `Set`, `Map`).

### 2. Flutter UI & Basics
*   **[flutter_widgets_example.dart](lib/flutter_widget_example/flutter_widgets_example.dart)**
    *   `StatelessWidget` vs `StatefulWidget`.
    *   Basic Widget composition.
    *   Hot Reload vs Hot Restart concepts.
*   **[flutter_layout_nav_example.dart](lib/flutter_layout_nav_example/flutter_layout_nav_example.dart)**
    *   Layouts: `Row`, `Column`, `Expanded`, `SizedBox`.
    *   Styling: `Padding`, `Margin`, `BoxDecoration`.
    *   Material Design: `Scaffold`, `AppBar`, `FloatingActionButton`.
    *   Navigation: `Navigator.push`, `Navigator.pop`, and passing data via constructors.

### 3. State Management
*   **[flutter_bloc_cubit_example.dart](lib/flutter_bloc_cubit_example/flutter_bloc_cubit_example.dart)**
    *   **Cubit**: Simple function-based state management.
    *   **BLoC**: Event-driven state management.
    *   Providers and Builders (`BlocProvider`, `BlocBuilder`).

### 4. Networking (API Calling)
*   **[flutter_api_http_example.dart](lib/flutter_api_http_example/flutter_api_http_example.dart)**
    *   Using the standard `http` package.
    *   JSON parsing into Model classes.
    *   Handling Loading/Error/Data states with `FutureBuilder`.
*   **[flutter_api_dio_example.dart](lib/flutter_api_dio_example/flutter_api_dio_example.dart)**
    *   Using the advanced `dio` package.
    *   Interceptors and Global configurations.
    *   Advanced error handling with `DioException`.

### 5. Local Storage & Databases
*   **[flutter_shared_prefs_example.dart](lib/flutter_shared_prefs_example/flutter_shared_prefs_example.dart)**
    *   Storing simple Key-Value pairs.
    *   Persistent user settings (e.g., Theme, Username).
*   **[flutter_secure_storage_example.dart](lib/flutter_secure_storage_example/flutter_secure_storage_example.dart)**
    *   Encrypted storage for sensitive data (Tokens, API Keys).
    *   Keychain (iOS) and KeyStore (Android) integration.
*   **[flutter_hive_example.dart](lib/flutter_hive_example/flutter_hive_example.dart)**
    *   NoSQL Database with **Hive**.
    *   Fast, lightweight local storage.
    *   Reactive UI using `ValueListenableBuilder`.

### 6. Advanced Data Handling
*   **[flutter_multi_datasource_example.dart](lib/flutter_multi_datasource_example/flutter_multi_datasource_example.dart)**
    *   **Repository Pattern**.
    *   Handling multiple data sources (Remote API + Local Cache).
    *   Offline-first strategy implementation.

---

## 🚀 How to Run
Each file is a standalone example with its own `main()` function. You can run them using the flutter command:

```bash
flutter run lib/filename.dart
```

For the pure Dart example:
```bash
dart lib/dart_examples.dart
```
