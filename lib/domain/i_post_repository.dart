import 'dart:typed_data';
import 'post.dart';

abstract class IPostRepository {
  Stream<List<Post>> watchLatest({int limit});
  Future<Post> uploadPost({
    required String userId,
    required String userEmail,
    required Uint8List imageBytes,
    String caption,
  });
  Future<void> likePost(String postId);
}
