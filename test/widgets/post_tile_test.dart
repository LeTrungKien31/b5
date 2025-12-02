import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:post/domain/post.dart';
import 'package:post/presentation/widgets/post_tile.dart';

void main() {
  testWidgets('PostTile shows email, caption and likes', (tester) async {
    final p = Post(
      id: '1',
      userId: 'u',
      userEmail: 'user@test.com',
      imageUrl: 'https://example.com/img.jpg', // sẽ không tải trong test
      caption: 'Caption here',
      createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
      likes: 3,
    );

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: PostTile(post: p, onLike: () {})),
    ));

    expect(find.text('user@test.com'), findsOneWidget);
    expect(find.text('Caption here'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
  });
}
