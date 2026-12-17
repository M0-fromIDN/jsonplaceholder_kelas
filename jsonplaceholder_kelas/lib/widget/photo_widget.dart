import 'package:flutter/material.dart';
import '../model/photos.dart';

const _cream = Color(0xFFFFF0D8);
const _badge = Color(0xFFD8C9B1);
const _forest = Color(0xFF294329);
const _ink = Color(0xFF483B38);
const _body = Color(0xFF806A58);

class PhotoWidget extends StatelessWidget {
  final Photos photos;
  const PhotoWidget({super.key, required this.photos});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: _cream,
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(11),
            child: Image.network(
              photos.thumbnailUrl,
              width: 58,
              height: 58,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _imagePlaceholder(58),
            ),
          ),
          title: Text(
            photos.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: _ink,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(
              'PHOTO ${photos.id.toString().padLeft(3, '0')}  ·  ALBUM ${photos.albumId}',
              style: const TextStyle(
                color: _body,
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
              ),
            ),
          ),
          trailing: const Icon(Icons.open_in_full, size: 18, color: _forest),
          onTap: () => _showPhoto(context),
        ),
      ),
    );
  }

  Widget _imagePlaceholder(double size) => Container(
        width: size,
        height: size,
        color: _badge,
        child: const Icon(Icons.broken_image_outlined, color: _forest),
      );

  void _showPhoto(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: const Color(0xFFE7E9DE),
        insetPadding: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620, maxHeight: 760),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 12, 12, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        photos.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _ink,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Close',
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close, color: _ink),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: Image.network(
                      photos.url,
                      fit: BoxFit.contain,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return const SizedBox(
                          height: 280,
                          child: Center(
                            child: CircularProgressIndicator(color: _forest),
                          ),
                        );
                      },
                      errorBuilder: (_, __, ___) => SizedBox(
                        height: 240,
                        child: Center(child: _imagePlaceholder(72)),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Photo ${photos.id}  ·  Album ${photos.albumId}',
                    style: const TextStyle(color: _body, fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
