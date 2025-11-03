import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/post.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import 'provider_states/post_state.dart';

final apiServiceProvider = Provider<ApiService>((ref) => ApiService());
final storageServiceProvider =
    Provider<StorageService>((ref) => StorageService());



class PostNotifier extends StateNotifier<PostState> {
  final ApiService _apiService;
  final StorageService _storageService;

  PostNotifier(this._apiService, this._storageService) : super(PostState()) {
    _loadCachedPosts();
  }

  Future<void> _loadCachedPosts() async {
    final cachedPosts = await _storageService.loadPosts();
    if (cachedPosts != null && cachedPosts.isNotEmpty) {
      state = state.copyWith(posts: cachedPosts);
    } else {
      await fetchPosts();
    }
  }

  Future<void> fetchPosts() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final posts = await _apiService.fetchPosts();
      await _storageService.savePosts(posts);
      state = state.copyWith(posts: posts, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  void updatePost(Post updatedPost) {
    final updatedPosts = state.posts.map((post) {
      return post.id == updatedPost.id ? updatedPost : post;
    }).toList();

    state = state.copyWith(posts: updatedPosts);
    _storageService.savePosts(updatedPosts);
  }

  Post? getPostById(int id) {
    try {
      return state.posts.firstWhere((post) => post.id == id);
    } catch (e) {
      return null;
    }
  }
}

final postProvider = StateNotifierProvider<PostNotifier, PostState>((ref) {
  return PostNotifier(
    ref.watch(apiServiceProvider),
    ref.watch(storageServiceProvider),
  );
});
