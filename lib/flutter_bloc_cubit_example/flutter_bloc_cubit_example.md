# Flutter BLoC and Cubit Example

This example demonstrates state management using the `flutter_bloc` package, contrasting the simpler Cubit approach with the event-driven BLoC approach.

## Topics Covered

### 1. Cubit
- **`CounterCubit`**: Extending `Cubit<int>` and using simple functions to emit new states.
- Ideal for simpler logic where events aren't strictly necessary.

### 2. BLoC
- **`CounterEvent`**: Defining events for incrementing and decrementing.
- **`CounterBloc`**: Mapping events to state transitions using the `on<Event>` handler.
- Provides better traceability for complex applications.

### 3. Integration
- **`MultiBlocProvider`**: Providing multiple state managers to the widget tree.
- **`BlocBuilder`**: Efficiently rebuilding the UI when the state changes.
- **`context.read()`**: Triggering state transitions from the UI.

## How to Run
```bash
flutter run lib/flutter_bloc_cubit_example.dart
```
