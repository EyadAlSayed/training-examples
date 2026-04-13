import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

/**
 * Created by Eng.Eyad AlSayed on 11/04/2026.
 * API Calling using the 'dio' package.
 */

void main() {
  runApp(const DioExampleApp());
}

class DioExampleApp extends StatelessWidget {
  const DioExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const DioPostScreen(),
    );
  }
}

// 1. Model Class
class Post {
  final int id;
  final String title;
  final String body;

  Post({required this.id, required this.title, required this.body});

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(id: json['id'], title: json['title'], body: json['body']);
  }
}

// 2. API Service using Dio
class DioService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 3),
    ),
  );

  DioService() {
    // Optional: Add interceptors for logging or header injection
    _dio.interceptors.add(LogInterceptor(responseBody: true));
  }

  Future<List<Post>> fetchPosts() async {
    try {
      final response = await _dio.get('/posts');

      if (response.statusCode == 200) {
        // Dio automatically decodes JSON response body into Map or List
        List<dynamic> data = response.data;
        return data.map((json) => Post.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load posts');
      }
    } on DioException catch (e) {
      // Handle Dio-specific errors (timeout, no internet, etc.)
      String errorMessage = 'Unexpected error occurred';
      if (e.type == DioExceptionType.connectionTimeout) {
        errorMessage = 'Connection Timeout';
      } else if (e.response != null) {
        errorMessage = 'Server error: ${e.response?.statusCode}';
      }
      throw Exception(errorMessage);
    }
  }
}

// 3. UI Implementation
class DioPostScreen extends StatefulWidget {
  const DioPostScreen({super.key});

  @override
  State<DioPostScreen> createState() => _DioPostScreenState();
}

class _DioPostScreenState extends State<DioPostScreen> {
  late Future<List<Post>> _postsFuture;
  final DioService _dioService = DioService();

  @override
  void initState() {
    super.initState();
    _postsFuture = _dioService.fetchPosts();
  }

  void _refresh() {
    setState(() {
      _postsFuture = _dioService.fetchPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dio API Example'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _refresh),
        ],
      ),
      body: FutureBuilder<List<Post>>(
        future: _postsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 60,
                    ),
                    const SizedBox(height: 10),
                    Text('${snapshot.error}', textAlign: TextAlign.center),
                    ElevatedButton(
                      onPressed: _refresh,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          } else if (snapshot.hasData) {
            final posts = snapshot.data!;
            return ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${posts[index].id}')),
                    title: Text(
                      posts[index].title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(posts[index].body),
                  ),
                );
              },
            );
          }
          return const Center(child: Text('No data available'));
        },
      ),
    );
  }
}
