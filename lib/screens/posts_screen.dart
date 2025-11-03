import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:posts_app/screens/post_detail_screen.dart';

import '../providers/post_provider.dart';
import '../providers/provider_states/post_state.dart';

class PostsScreen extends ConsumerWidget {
  const PostsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final postState = ref.watch(postProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Post List'),
      ),
      body: _buildBody(context, ref, postState),
    );
  }

  Widget _buildBody(BuildContext context, WidgetRef ref, PostState postState) {
    if (postState.isLoading && postState.posts.isEmpty) {
      return Center(child: CircularProgressIndicator());
    }

    if (postState.error != null && postState.posts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Error: ${postState.error}'),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ref.read(postProvider.notifier).fetchPosts(),
              child: Text('Retry'),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => ref.read(postProvider.notifier).fetchPosts(),
      child: ListView.builder(
        itemCount: postState.posts.length,
        itemBuilder: (context, index) {
          final post = postState.posts[index];
          return Card(
            margin: EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            child: ListTile(
              title: Text(
                post.title,
                style: TextStyle(fontWeight: FontWeight.bold),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Text(
                post.body,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PostDetailScreen(postId: post.id),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
