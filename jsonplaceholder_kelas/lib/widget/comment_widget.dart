import 'package:flutter/material.dart';
import '../model/comments.dart';

class CommentWidget extends StatelessWidget {
  final Comments comments;
  const CommentWidget({super.key, required this.comments});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: theme.primaryColor,
                  ),
                  child: Text('${comments.id}',
                      style: const TextStyle(color: Colors.white)),
                ),
                Text('Post ID: ${comments.postId}'),
              ],
            ),
            const SizedBox(height: 8),
            Text(comments.name,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 2),
            Row(
              children: [
                const Icon(Icons.email_outlined, size: 14),
                const SizedBox(width: 4),
                Text(comments.email, style: const TextStyle(fontSize: 12)),
              ],
            ),
            const SizedBox(height: 6),
            Text(comments.body),
          ],
        ),
      ),
    );
  }
}
