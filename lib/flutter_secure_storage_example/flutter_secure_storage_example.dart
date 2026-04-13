import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/**
 * Created by Eng.Eyad AlSayed on 11/04/2026.
 * Flutter Secure Storage Example (Encrypted Local Storage).
 *
 * Secure Storage is ideal for sensitive data like:
 * - Auth Tokens (JWT)
 * - User Credentials
 * - API Keys
 */

void main() {
  runApp(const SecureStorageApp());
}

class SecureStorageApp extends StatelessWidget {
  const SecureStorageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const SecureStorageScreen(),
    );
  }
}

class SecureStorageScreen extends StatefulWidget {
  const SecureStorageScreen({super.key});

  @override
  State<SecureStorageScreen> createState() => _SecureStorageScreenState();
}

class _SecureStorageScreenState extends State<SecureStorageScreen> {
  // 1. Initialize the storage
  final _storage = const FlutterSecureStorage();

  final TextEditingController _tokenController = TextEditingController();
  String _savedToken = 'Not Set';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _readToken();
  }

  // 2. Read Data
  Future<void> _readToken() async {
    setState(() => _isLoading = true);
    // Read value from secure storage
    final token = await _storage.read(key: 'auth_token');
    setState(() {
      _savedToken = token ?? 'No token found';
      _isLoading = false;
    });
  }

  // 3. Write Data
  Future<void> _writeToken() async {
    if (_tokenController.text.isEmpty) return;

    setState(() => _isLoading = true);
    // Write value to secure storage
    await _storage.write(key: 'auth_token', value: _tokenController.text);

    _tokenController.clear();
    await _readToken(); // Refresh the displayed token

    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Token Saved Securely!')));
    }
  }

  // 4. Delete Data
  Future<void> _deleteToken() async {
    setState(() => _isLoading = true);
    // Delete value from secure storage
    await _storage.delete(key: 'auth_token');
    await _readToken();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Token Deleted!'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // 5. Delete All Data
  Future<void> _deleteAll() async {
    await _storage.deleteAll();
    await _readToken();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Secure Storage'),
        backgroundColor: Colors.teal.shade100,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.lock_outline, size: 80, color: Colors.teal),
            const SizedBox(height: 24),

            const Text(
              'Secure Storage (Encrypted)',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),

            TextField(
              controller: _tokenController,
              decoration: const InputDecoration(
                labelText: 'Enter Sensitive Token/Key',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.vpn_key),
              ),
            ),
            const SizedBox(height: 16),

            ElevatedButton.icon(
              onPressed: _isLoading ? null : _writeToken,
              icon: const Icon(Icons.save),
              label: const Text('Save Token Encrypted'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
              ),
            ),

            const Divider(height: 48),

            const Text(
              'Current Saved Token:',
              style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: _isLoading
                  ? const Center(
                      child: SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  : Text(
                      _savedToken,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 16,
                      ),
                    ),
            ),

            const SizedBox(height: 24),

            OutlinedButton.icon(
              onPressed: _isLoading ? null : _deleteToken,
              icon: const Icon(Icons.delete),
              label: const Text('Delete Token'),
              style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
            ),

            const Spacer(),

            const Text(
              'Note: Data is encrypted and stored in KeyChain (iOS) or KeyStore (Android).',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
