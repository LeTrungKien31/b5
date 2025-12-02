import 'dart:typed_data';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../application/post_service.dart';
import '../../domain/post.dart';
import '../../infrastructure/firebase_post_repository.dart';
import '../widgets/post_tile.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  late final PostService service;

  @override
  void initState() {
    super.initState();
    service = PostService(FirebasePostRepository());
  }

  Future<void> _pickAndUpload() async {
    final picker = ImagePicker();
    final x = await picker.pickImage(source: ImageSource.gallery, imageQuality: 85);
    if (x == null) return;

    final bytes = await x.readAsBytes();
    final caption = await _askCaption(context);
    if (!mounted) return;

    final u = FirebaseAuth.instance.currentUser!;
    try {
      await service.create(
        userId: u.uid,
        userEmail: u.email ?? '',
        imageBytes: bytes as Uint8List,
        caption: caption ?? '',
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Tải ảnh thất bại: $e')));
    }
  }

  Future<String?> _askCaption(BuildContext context) async {
    final c = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Mô tả ảnh'),
        content: TextField(
          controller: c,
          maxLines: 2,
          decoration: const InputDecoration(hintText: 'Nhập mô tả (tuỳ chọn)'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Bỏ qua')),
          ElevatedButton(onPressed: () => Navigator.pop(context, c.text), child: const Text('Xong')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final u = FirebaseAuth.instance.currentUser!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chia sẻ Ảnh'),
        actions: [
          IconButton(
            tooltip: 'Đăng xuất',
            onPressed: () => FirebaseAuth.instance.signOut(),
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: StreamBuilder<List<Post>>(
        stream: service.feed(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(child: Text('Lỗi tải feed: ${snap.error}'));
          }
          final posts = snap.data ?? const [];
          if (posts.isEmpty) {
            return const Center(child: Text('Hãy đăng ảnh đầu tiên!'));
          }
          return GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, mainAxisSpacing: 8, crossAxisSpacing: 8, childAspectRatio: 0.75),
            itemCount: posts.length,
            itemBuilder: (_, i) => PostTile(
              post: posts[i],
              onLike: () => service.like(posts[i].id),
              highlight: posts[i].userId == u.uid,
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _pickAndUpload,
        icon: const Icon(Icons.add_a_photo),
        label: const Text('Đăng ảnh'),
      ),
    );
  }
}
