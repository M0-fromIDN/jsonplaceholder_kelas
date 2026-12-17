import 'package:flutter/material.dart';
import '../model/albums.dart';

const _cream = Color(0xFFFFF0D8);
const _badge = Color(0xFFD8C9B1);
const _forest = Color(0xFF294329);
const _ink = Color(0xFF483B38);
const _body = Color(0xFF806A58);

class AlbumWidget extends StatelessWidget {
  final Albums albums;
  const AlbumWidget({super.key, required this.albums});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: _cream,
        borderRadius: BorderRadius.circular(19),
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: _badge,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.photo_library_outlined,
                color: _forest, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  albums.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  'ALBUM ${albums.id.toString().padLeft(3, '0')}  ·  USER ${albums.userId}',
                  style: const TextStyle(
                    color: _body,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
