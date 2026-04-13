# Flutter API Calling with HTTP Example

This example demonstrates how to perform basic REST API operations using the standard `http` package.

## Topics Covered

### 1. Networking with `http`
- Making GET requests.
- Status code handling.
- URL parsing with `Uri`.

### 2. Model Mapping
- Creating a `Post` data model.
- Using **`factory Post.fromJson()`** for safe JSON parsing.

### 3. UI and Async handling
- **`FutureBuilder`**: Managing the lifecycle of an asynchronous task in the UI.
- Handling **Loading**, **Error**, and **Success** states reactively.
- Displaying data using a **`ListView.separated`**.

## How to Run
```bash
flutter run lib/flutter_api_http_example.dart
```
