# Flutter API Calling with Dio Example

This example demonstrates how to use the `dio` package for more advanced networking needs.

## Topics Covered

### 1. Dio Configuration
- **`BaseOptions`**: Setting a base URL and global timeouts.
- **Interceptors**: Adding custom logic (like logging) for all requests and responses.

### 2. Networking with `dio`
- Using the `Dio` client for GET requests.
- Dio handles automatic JSON decoding, unlike the `http` package.

### 3. Advanced Error Handling
- Catching and processing **`DioException`**.
- Handling specific types of network errors, such as connection timeouts.

## How to Run
```bash
flutter run lib/flutter_api_dio_example.dart
```
