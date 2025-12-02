import 'dart:typed_data';
import '../domain/post.dart';
import '../domain/i_post_repository.dart';

class PostService {
  final IPostRepository repo;
  PostService(this.repo);

  Stream<List<Post>> feed() => repo.watchLatest();

  Future<Post> create({
    required String userId,
    required String userEmail,
    required Uint8List imageBytes,
    String caption = '',
  }) =>
      repo.uploadPost(
        userId: userId,
        userEmail: userEmail,
        imageBytes: imageBytes,
        caption: caption,
      );

  Future<void> like(String postId) => repo.likePost(postId);
}
