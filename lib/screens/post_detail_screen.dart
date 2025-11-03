import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/post_provider.dart';

class PostDetailScreen extends ConsumerStatefulWidget {
  final int postId;

  const PostDetailScreen({super.key, required this.postId});

  @override
  ConsumerState<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends ConsumerState<PostDetailScreen> {
  late TextEditingController _titleController;
  late TextEditingController _bodyController;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _bodyController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final post = ref.read(postProvider.notifier).getPostById(widget.postId);

    if (post == null) {
      return Scaffold(
        appBar: AppBar(title: Text('Post Not Found')),
        body: Center(child: Text('Post not found')),
      );
    }

    if (_titleController.text.isEmpty && !_isEditing) {
      _titleController.text = post.title;
    }

    if (_bodyController.text.isEmpty && !_isEditing) {
      _bodyController.text = post.body;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Post Details'),
        actions: [
          if (_isEditing)
            IconButton(
              icon: Icon(Icons.check),
              onPressed: () {
                final updatedPost = post.copyWith(
                  title: _titleController.text,
                  body: _bodyController.text,
                );
                ref.read(postProvider.notifier).updatePost(updatedPost);
                setState(() => _isEditing = false);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Post updated successfully')),
                );
              },
            )
          else
            IconButton(
              icon: Icon(Icons.edit),
              onPressed: () => setState(() => _isEditing = true),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
          children: [
            Text('Post ID: ${post.id}'),
            Text('User ID: ${post.userId}'),
            Text('Title:-'),
            if (_isEditing)
              TextEditWidget(titleController: _titleController)
            else
              Text(
                post.title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            Text('Body:-'),
            if (_isEditing)
              TextEditWidget(titleController: _bodyController)
            else
              Text(
                post.body,
                style: TextStyle(fontSize: 16),
              ),
          ],
        ),
      ),
    );
  }
}

class TextEditWidget extends StatelessWidget {
  const TextEditWidget({
    super.key,
    required TextEditingController titleController,
  }) : _titleController = titleController;

  final TextEditingController _titleController;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _titleController,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        hintText: 'Enter title',
      ),
      maxLines: null,
    );
  }
}
