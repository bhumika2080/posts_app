import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/post.dart';

class StorageService {
  final FlutterSecureStorage _storage;
  static const String _postsKey = 'cached_posts';

  StorageService({FlutterSecureStorage? storage})
      : _storage = storage ?? FlutterSecureStorage();

  Future<void> savePosts(List<Post> posts) async {
    try {
      final jsonList = posts.map((post) => post.toJson()).toList();
      final jsonString = json.encode(jsonList);
      await _storage.write(key: _postsKey, value: jsonString);
    } catch (e) {
      throw Exception('Failed to save posts: $e');
    }
  }

  Future<List<Post>?> loadPosts() async {
    try {
      final jsonString = await _storage.read(key: _postsKey);
      if (jsonString != null) {
        final List<dynamic> jsonList = json.decode(jsonString);
        return jsonList.map((json) => Post.fromJson(json)).toList();
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<void> clearCache() async {
    await _storage.delete(key: _postsKey);
  }
}
