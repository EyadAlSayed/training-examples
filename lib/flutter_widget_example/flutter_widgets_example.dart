import 'package:flutter/material.dart';

/**
 * Created by Eng.Eyad AlSayed on 11/04/2026.
 * Flutter Widgets, State management, and Methods example.
 *
 * --- Hot Reload vs Hot Restart ---
 * Hot Reload (Ctrl+\ or Cmd+\):
 * - Loads code changes into the VM and rebuilds the widget tree.
 * - Maintains the "State" of your app (e.g., text in a field or counter value).
 *
 * Hot Restart:
 * - Rebuilds the app from scratch.
 * - Loses the "State" and returns the app to its initial values.
 */

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Widgets Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const WidgetsDemoPage(),
    );
  }
}

class WidgetsDemoPage extends StatelessWidget {
  const WidgetsDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Widgets & State Demo')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. StatelessWidget Example
            const SectionTitle(title: '1. StatelessWidget'),
            const SimpleStatelessWidget(message: 'I am static and simple!'),

            const Divider(),

            // 2. StatefulWidget Example
            const SectionTitle(title: '2. StatefulWidget'),
            const CounterStatefulWidget(),

            const Divider(),

            // 3. Widget Method Example
            const SectionTitle(title: '3. Widget via Method'),
            _buildCustomMethodWidget('This widget was created by a method'),

            const SizedBox(height: 20),
            const Text(
              'Try changing colors and pressing "Hot Reload"!\n'
              'Notice how the counter keeps its value.',
              textAlign: TextAlign.center,
              style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  // --- Widget Method Example ---
  // Using a method to return a widget.
  // Note: For complex UI, creating a separate class is usually preferred for performance.
  Widget _buildCustomMethodWidget(String text) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.amber.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.amber),
      ),
      child: Row(
        children: [
          const Icon(Icons.info, color: Colors.amber),
          const SizedBox(width: 10),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

// 1. StatelessWidget: Use this when the UI doesn't change based on internal data.
class SimpleStatelessWidget extends StatelessWidget {
  final String message;

  const SimpleStatelessWidget({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Text(
        message,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      ),
    );
  }
}

// 2. StatefulWidget: Use this when the widget needs to track data that changes (State).
class CounterStatefulWidget extends StatefulWidget {
  const CounterStatefulWidget({super.key});

  @override
  State<CounterStatefulWidget> createState() => _CounterStatefulWidgetState();
}

class _CounterStatefulWidgetState extends State<CounterStatefulWidget> {
  int _counter = 0;

  void _incrementCounter() {
    // setState() tells Flutter that the internal state changed and the UI should rebuild.
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Counter Value: $_counter',
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          onPressed: _incrementCounter,
          icon: const Icon(Icons.add),
          label: const Text('Increment'),
        ),
      ],
    );
  }
}

// Helper Widget for UI consistency
class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.grey.shade200,
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.blueGrey,
        ),
      ),
    );
  }
}
