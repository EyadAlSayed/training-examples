# Flutter Hive Example

This example demonstrates how to use the fast, lightweight NoSQL database **Hive** for local storage in Flutter.

## Topics Covered

### 1. Initialization
- **`Hive.initFlutter()`**: Setting up Hive for Flutter.
- **`Hive.openBox()`**: Opening persistent storage containers.

### 2. CRUD Operations
- **`box.put()`**: Storing data by key.
- **`box.add()`**: Adding to a list-like collection.
- **`box.getAt()`** and **`box.deleteAt()`**: Managing data by index.

### 3. Reactive UI
- **`ValueListenableBuilder`**: Automatically rebuilding the UI whenever the data in the box changes.

## How to Run
```bash
flutter run lib/flutter_hive_example.dart
```
