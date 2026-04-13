import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

/**
 * Created by Eng.Eyad AlSayed on 11/04/2026.
 * Hive Database Example (NoSQL Local Storage).
 */

void main() async {
  // 1. Initialize Hive for Flutter
  await Hive.initFlutter();

  // 2. Open a box (like a table in SQL)
  await Hive.openBox('myBox');

  runApp(const HiveApp());
}

class HiveApp extends StatelessWidget {
  const HiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const HiveScreen(),
    );
  }
}

class HiveScreen extends StatefulWidget {
  const HiveScreen({super.key});

  @override
  State<HiveScreen> createState() => _HiveScreenState();
}

class _HiveScreenState extends State<HiveScreen> {
  // Reference to our opened box
  final _myBox = Hive.box('myBox');
  final TextEditingController _controller = TextEditingController();

  // 3. Write Data
  void _writeData() {
    if (_controller.text.isNotEmpty) {
      // Put stores data by key. It overwrites if key exists.
      _myBox.put('last_entry', _controller.text);
      // You can also add to a list without a key
      _myBox.add(_controller.text);

      _controller.clear();
      setState(() {}); // Rebuild to show new data
    }
  }

  // 4. Delete Data
  void _deleteData(int index) {
    _myBox.deleteAt(index);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hive NoSQL Database')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: 'Enter something to save...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _writeData,
              child: const Text('Add to Hive'),
            ),

            const Divider(height: 30),

            // Displaying specific key
            Text(
              'Last Key Entry: ${_myBox.get('last_entry') ?? "None"}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),
            const Text('All Items (List):'),

            // 5. Read Data (using Watchable for reactive UI)
            Expanded(
              child: ValueListenableBuilder(
                valueListenable: _myBox.listenable(),
                builder: (context, Box box, _) {
                  if (box.isEmpty)
                    return const Center(child: Text('Empty Box'));

                  return ListView.builder(
                    itemCount: box.length,
                    itemBuilder: (context, index) {
                      // Note: indexes for add() might not match 'last_entry' key
                      final item = box.getAt(index);
                      return Card(
                        child: ListTile(
                          title: Text(item.toString()),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _deleteData(index),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
