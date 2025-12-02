import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';
import '../domain/post.dart';
import '../domain/i_post_repository.dart';

class FirebasePostRepository implements IPostRepository {
  final _fs = FirebaseFirestore.instance;
  final _st = FirebaseStorage.instance;
  final _uuid = const Uuid();

  @override
  Stream<List<Post>> watchLatest({int limit = 100}) {
    return _fs
        .collection('posts')
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots()
        .map((s) => s.docs.map((d) => Post.fromJson(d.data())).toList());
  }

  @override
  Future<Post> uploadPost({
    required String userId,
    required String userEmail,
    required Uint8List imageBytes,
    String caption = '',
  }) async {
    final id = _uuid.v4();
    final path = 'posts/$userId/$id.jpg';

    try {
      // 1) Upload file
      final ref = _st.ref().child(path);
      await ref.putData(imageBytes, SettableMetadata(contentType: 'image/jpeg'));

      // 2) Lấy URL
      final url = await ref.getDownloadURL();

      // 3) Ghi Firestore
      final post = Post.create(
        id: id,
        userId: userId,
        userEmail: userEmail,
        imageUrl: url,
        caption: caption,
      );

      await _fs.collection('posts').doc(id).set(post.toJson());
      return post;
    // ignore: unused_catch_clause
    } on FirebaseException catch (e) {
      // In ra để debug nhanh nếu còn vướng rules
      // (Ví dụ: storage/unauthorized, storage/object-not-found, permission-denied, ...)
      // print('FirebaseException code=${e.code} message=${e.message}');
      rethrow;
    }
  }

  @override
  Future<void> likePost(String postId) async {
    final doc = _fs.collection('posts').doc(postId);
    await _fs.runTransaction((tx) async {
      final snap = await tx.get(doc);
      if (!snap.exists) return;
      final likes = (snap.data()!['likes'] as num?)?.toInt() ?? 0;
      tx.update(doc, {'likes': likes + 1});
    });
  }
}
