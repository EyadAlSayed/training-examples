import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

/**
 * Created by Eng.Eyad AlSayed on 11/04/2026.
 * Multiple Data Source Example (API + Local Hive Cache).
 */

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();
  await Hive.openBox('posts_cache');

  runApp(const MultiSourceApp());
}

class MultiSourceApp extends StatelessWidget {
  const MultiSourceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: BlocProvider(
        create: (context) => PostCubit(PostRepository())..loadPosts(),
        child: const PostListScreen(),
      ),
    );
  }
}

// ==========================================
// 1. Model
// ==========================================
class Post {
  final int id;
  final String title;

  Post({required this.id, required this.title});

  factory Post.fromJson(Map<String, dynamic> json) =>
      Post(id: json['id'], title: json['title']);

  Map<String, dynamic> toJson() => {'id': id, 'title': title};
}

// ==========================================
// 2. Repository (Orchestrator)
// ==========================================
class PostRepository {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com'),
  );
  final Box _cache = Hive.box('posts_cache');

  Future<List<Post>> getPosts() async {
    // Strategy: Return cached data if available, then fetch from API to update

    // 1. Try to get from Local DataSource (Hive)
    if (_cache.isNotEmpty) {
      print('Loading from Hive Cache...');
      final cachedData = _cache.values.toList();
      return cachedData
          .map((e) => Post.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }

    // 2. If empty, fetch from Remote DataSource (API)
    return _fetchFromApi();
  }

  Future<List<Post>> _fetchFromApi() async {
    print('Fetching from API...');
    try {
      final response = await _dio.get('/posts');
      final List<dynamic> data = response.data;
      final posts = data.map((json) => Post.fromJson(json)).take(10).toList();

      // 3. Save to Hive for next time (Caching)
      await _cache.clear();
      for (var post in posts) {
        await _cache.add(post.toJson());
      }

      return posts;
    } catch (e) {
      throw Exception('Failed to fetch data from API');
    }
  }

  Future<void> refreshPosts() async {
    await _fetchFromApi();
  }
}

// ==========================================
// 3. State Management (Cubit)
// ==========================================
abstract class PostState {}

class PostInitial extends PostState {}

class PostLoading extends PostState {}

class PostLoaded extends PostState {
  final List<Post> posts;
  final String source;

  PostLoaded(this.posts, this.source);
}

class PostError extends PostState {
  final String message;

  PostError(this.message);
}

class PostCubit extends Cubit<PostState> {
  final PostRepository repository;

  PostCubit(this.repository) : super(PostInitial());

  Future<void> loadPosts() async {
    emit(PostLoading());
    try {
      final posts = await repository.getPosts();
      emit(PostLoaded(posts, "Cache/API"));
    } catch (e) {
      emit(PostError(e.toString()));
    }
  }

  Future<void> syncWithApi() async {
    emit(PostLoading());
    try {
      final posts = await repository._fetchFromApi();
      emit(PostLoaded(posts, "Fresh from API"));
    } catch (e) {
      emit(PostError(e.toString()));
    }
  }
}

// ==========================================
// 4. UI
// ==========================================
class PostListScreen extends StatelessWidget {
  const PostListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Multi-Source Data'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            onPressed: () => context.read<PostCubit>().syncWithApi(),
            tooltip: 'Sync with API',
          ),
        ],
      ),
      body: BlocBuilder<PostCubit, PostState>(
        builder: (context, state) {
          if (state is PostLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is PostError) {
            return Center(child: Text(state.message));
          } else if (state is PostLoaded) {
            return Column(
              children: [
                Container(
                  width: double.infinity,
                  color: Colors.amber.shade100,
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    'Data Source: ${state.source}',
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: state.posts.length,
                    itemBuilder: (context, index) {
                      final post = state.posts[index];
                      return ListTile(
                        leading: CircleAvatar(child: Text('${post.id}')),
                        title: Text(post.title),
                      );
                    },
                  ),
                ),
              ],
            );
          }
          return const Center(child: Text('Press sync to load data'));
        },
      ),
    );
  }
}
