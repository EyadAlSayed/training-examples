# Flutter Multiple Data Source Example

This example demonstrates the **Repository Pattern** for coordinating between a remote API and a local Hive cache to provide a seamless user experience.

## Topics Covered

### 1. Repository Pattern
- **`PostRepository`**: Acting as the single source of truth for the application.
- Orchestrating logic between local and remote data sources.

### 2. Caching Strategy
- **Local First**: Returning cached data immediately to keep the UI fast.
- **Remote Refresh**: Fetching the latest data from the API and updating the local cache.

### 3. State Management with Cubit
- Managing the transition between **Loading**, **Loaded**, and **Error** states.
- Implementing manual synchronization to allow users to force a refresh from the cloud.

### 4. Implementation Details
- Using **Dio** for network requests.
- Using **Hive** for efficient local object storage.

## How to Run
```bash
flutter run lib/flutter_multi_datasource_example.dart
```
