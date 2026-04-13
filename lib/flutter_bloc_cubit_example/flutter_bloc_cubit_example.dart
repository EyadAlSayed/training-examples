import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/**
 * Created by Eng.Eyad AlSayed on 11/04/2026.
 * BLoC and Cubit State Management.
 */

void main() {
  runApp(const BlocCubitApp());
}

class BlocCubitApp extends StatelessWidget {
  const BlocCubitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MultiBlocProvider(
        providers: [
          // Providing both Cubit and Bloc to the widget tree
          BlocProvider(create: (context) => CounterCubit()),
          BlocProvider(create: (context) => CounterBloc()),
        ],
        child: const StateManagementScreen(),
      ),
    );
  }
}

// ==========================================
// 1. Cubit Example
// ==========================================
// Cubit is a simpler version of Bloc. It uses functions to emit states.
class CounterCubit extends Cubit<int> {
  CounterCubit() : super(0);

  void increment() => emit(state + 1);

  void decrement() => emit(state - 1);
}

// ==========================================
// 2. Bloc Example
// ==========================================
// Bloc is more formal. It uses "Events" to trigger state changes.

// Events
abstract class CounterEvent {}

class IncrementEvent extends CounterEvent {}

class DecrementEvent extends CounterEvent {}

// Bloc
class CounterBloc extends Bloc<CounterEvent, int> {
  CounterBloc() : super(0) {
    // Registering event handlers
    on<IncrementEvent>((event, emit) => emit(state + 1));
    on<DecrementEvent>((event, emit) => emit(state - 1));
  }
}

// ==========================================
// UI Implementation
// ==========================================
class StateManagementScreen extends StatelessWidget {
  const StateManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cubit vs BLoC')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Cubit UI Section
            _buildSectionTitle('Cubit (Simple Functions)'),
            BlocBuilder<CounterCubit, int>(
              builder: (context, state) {
                return Text(
                  'Cubit Value: $state',
                  style: const TextStyle(fontSize: 32),
                );
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: () => context.read<CounterCubit>().decrement(),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () => context.read<CounterCubit>().increment(),
                ),
              ],
            ),

            const Divider(height: 40),

            // Bloc UI Section
            _buildSectionTitle('BLoC (Event Based)'),
            BlocBuilder<CounterBloc, int>(
              builder: (context, state) {
                return Text(
                  'BLoC Value: $state',
                  style: const TextStyle(fontSize: 32),
                );
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.exposure_minus_1),
                  onPressed: () =>
                      context.read<CounterBloc>().add(DecrementEvent()),
                ),
                IconButton(
                  icon: const Icon(Icons.plus_one),
                  onPressed: () =>
                      context.read<CounterBloc>().add(IncrementEvent()),
                ),
              ],
            ),

            const Spacer(),
            const Text(
              'Cubit: Use for simple state logic.\n'
              'BLoC: Use for complex logic and traceability.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 18,
          color: Colors.blue,
        ),
      ),
    );
  }
}
