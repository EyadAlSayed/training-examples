import 'package:flutter/material.dart';

/**
 * Created by Eng.Eyad AlSayed on 11/04/2026.
 * Layout, Styling, Material Design, and Navigation.
 */

void main() {
  runApp(const LayoutNavApp());
}

class LayoutNavApp extends StatelessWidget {
  const LayoutNavApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Layout & Navigation Demo',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // Defining Home directly
      home: const HomeScreen(),
    );
  }
}

// --- 3. Material Design Widgets (Scaffold, AppBar) ---
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Layout & Styling'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(icon: const Icon(Icons.help_outline), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          // --- 1. Layout Widgets (Column) ---
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 2. Styling (Container, Margin, Padding, Decoration) ---
            Container(
              margin: const EdgeInsets.all(16.0), // Outer space
              padding: const EdgeInsets.all(20.0), // Inner space
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.deepPurple.shade200),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Column(
                children: [
                  Text(
                    'Container with Styling',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'This box demonstrates margin, padding, and decoration.',
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Row & Expanded Layout:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

            // --- 1. Layout Widgets (Row & Expanded) ---
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Container(
                      height: 60,
                      color: Colors.blue.shade200,
                      child: const Center(child: Text('Flex 2')),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 1,
                    child: Container(
                      height: 60,
                      color: Colors.green.shade200,
                      child: const Center(child: Text('Flex 1')),
                    ),
                  ),
                ],
              ),
            ),

            const Divider(),

            // --- 4. Navigation & Passing Data ---
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    const Text('Ready to see Navigation?'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 12,
                        ),
                      ),
                      onPressed: () {
                        // Navigating to DetailsScreen and passing data
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const DetailsScreen(
                              data: 'Hello from Home Screen!',
                            ),
                          ),
                        );
                      },
                      child: const Text('Go to Details Screen'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}

class DetailsScreen extends StatelessWidget {
  // --- Passing data between screens via Constructor ---
  final String data;

  const DetailsScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Details Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.info_outline, size: 64, color: Colors.deepPurple),
            const SizedBox(height: 16),
            const Text('Received Data:', style: TextStyle(color: Colors.grey)),
            Text(
              data,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                // Return to previous screen
                Navigator.pop(context);
              },
              child: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}
