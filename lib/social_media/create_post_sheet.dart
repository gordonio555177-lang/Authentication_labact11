import 'package:flutter/material.dart';

import 'post.dart';

class CreatePostSheet extends StatefulWidget {
  final String username;

  const CreatePostSheet({super.key, required this.username});

  @override
  State<CreatePostSheet> createState() => _CreatePostSheetState();
}

class _CreatePostSheetState extends State<CreatePostSheet> {
  final contentController = TextEditingController();
  final urlController = TextEditingController(); // <-- Added controller for Image URL

  @override
  void dispose() {
    contentController.dispose();
    urlController.dispose(); // <-- Dispose the new controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(24, 24, 24, 24 + bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Create Post as ${widget.username}',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: contentController,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'What is on your mind?',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          
          // --- NEW TEXT FIELD FOR IMAGE URL ---
          TextField(
            controller: urlController,
            decoration: const InputDecoration(
              hintText: 'Paste Image URL here (Optional)',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.image),
            ),
          ),
          // ------------------------------------
          
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    final text = contentController.text.trim();
                    final imageUrl = urlController.text.trim();

                    // Allow posting if there is text OR an image URL
                    if (text.isEmpty && imageUrl.isEmpty) return;

                    final newPost = Post(
                      username: widget.username,
                      content: text,
                      // Pass the URL if it's not empty, otherwise pass null
                      imageUrl: imageUrl.isNotEmpty ? imageUrl : null,
                    );
                    Navigator.of(context).pop(newPost);
                  },
                  child: const Text('Post'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}