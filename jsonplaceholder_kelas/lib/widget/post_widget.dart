import 'package:flutter/material.dart';
import '../model/posts.dart';

const _cream = Color(0xFFFFF0D8);
const _badge = Color(0xFFD8C9B1);
const _forest = Color(0xFF294329);
const _ink = Color(0xFF483B38);
const _body = Color(0xFF806A58);

class PostWidget extends StatelessWidget {
  final Posts posts;
  const PostWidget({super.key, required this.posts});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        color: _cream,
        borderRadius: BorderRadius.circular(19),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _PostBadge('POST #${posts.id.toString().padLeft(3, '0')}'),
              const Spacer(),
              const Icon(Icons.person_outline, size: 16, color: _forest),
              const SizedBox(width: 6),
              Text(
                'User ${posts.userId}',
                style: const TextStyle(
                  color: _body,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            posts.title,
            style: const TextStyle(
              color: _ink,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            posts.body,
            style: const TextStyle(
              color: _body,
              fontSize: 14,
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }
}

class _PostBadge extends StatelessWidget {
  final String label;
  const _PostBadge(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: _badge,
        borderRadius: BorderRadius.circular(9),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: _forest,
          fontSize: 11,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
