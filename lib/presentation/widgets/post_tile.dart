import 'package:flutter/material.dart';
import '../../domain/post.dart';

class PostTile extends StatelessWidget {
  final Post post;
  final VoidCallback onLike;
  final bool highlight;
  const PostTile({super.key, required this.post, required this.onLike, this.highlight = false});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: highlight ? Theme.of(context).colorScheme.secondaryContainer : null,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Image.network(post.imageUrl, fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const ColoredBox(color: Colors.black12)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(post.userEmail.isEmpty ? 'Ẩn danh' : post.userEmail,
                    maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(post.caption, maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 8),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.favorite_border),
                      onPressed: onLike,
                      tooltip: 'Thích',
                    ),
                    Text('${post.likes}'),
                    const Spacer(),
                    Text(
                      _formatTime(post.createdAt),
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final d = DateTime.now().difference(dt);
    if (d.inMinutes < 1) return 'vừa xong';
    if (d.inMinutes < 60) return '${d.inMinutes}p';
    if (d.inHours < 24) return '${d.inHours}g';
    return '${d.inDays}n';
  }
}
