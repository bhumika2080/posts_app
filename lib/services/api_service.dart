import 'package:dio/dio.dart';
import '../models/post.dart';

class ApiService {
  final Dio _dio;
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  ApiService({Dio? dio})
      : _dio = dio ??
            Dio(BaseOptions(
              baseUrl: baseUrl,
              headers: {
                'Content-Type': 'application/json',
                'Accept': 'application/json',
                'User-Agent': 'Flutter-App',
              },
            ));

  Future<List<Post>> fetchPosts() async {
    try {
      final response = await _dio.get('/posts');
      final List<dynamic> jsonList = response.data;
      return jsonList.map((json) => Post.fromJson(json)).toList();
    } on DioException catch (e) {
      throw Exception('Failed to load posts: ${e.message}');
    }
  }
}
