import 'package:flutter/foundation.dart';

@immutable
class Post {
  final String id;
  final String userId;
  final String userEmail;
  final String imageUrl;
  final String caption;
  final DateTime createdAt;
  final int likes;

  const Post({
    required this.id,
    required this.userId,
    required this.userEmail,
    required this.imageUrl,
    required this.caption,
    required this.createdAt,
    this.likes = 0,
  });

  factory Post.create({
    required String id,
    required String userId,
    required String userEmail,
    required String imageUrl,
    String caption = '',
    DateTime? createdAt,
  }) {
    if (imageUrl.isEmpty) {
      throw ArgumentError('imageUrl cannot be empty');
    }
    return Post(
      id: id,
      userId: userId,
      userEmail: userEmail,
      imageUrl: imageUrl,
      caption: caption.trim(),
      createdAt: createdAt ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'userEmail': userEmail,
        'imageUrl': imageUrl,
        'caption': caption,
        'createdAt': createdAt.millisecondsSinceEpoch,
        'likes': likes,
      };

  factory Post.fromJson(Map<String, dynamic> j) => Post(
        id: j['id'] as String,
        userId: j['userId'] as String,
        userEmail: j['userEmail'] as String? ?? '',
        imageUrl: j['imageUrl'] as String,
        caption: j['caption'] as String? ?? '',
        createdAt:
            DateTime.fromMillisecondsSinceEpoch((j['createdAt'] as num).toInt()),
        likes: (j['likes'] as num?)?.toInt() ?? 0,
      );
}
