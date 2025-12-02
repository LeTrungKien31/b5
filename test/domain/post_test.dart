import 'package:flutter_test/flutter_test.dart';
import 'package:post/domain/post.dart';

void main() {
  test('Post.create throws if imageUrl empty', () {
    expect(
      () => Post.create(
        id: '1',
        userId: 'u',
        userEmail: 'a@b.com',
        imageUrl: '',
      ),
      throwsA(isA<ArgumentError>()),
    );
  });

  test('Post serialization roundtrip', () {
    final p = Post.create(
      id: '1',
      userId: 'u',
      userEmail: 'a@b.com',
      imageUrl: 'https://x/y.jpg',
      caption: 'hello',
    );
    final q = Post.fromJson(p.toJson());
    expect(q.id, '1');
    expect(q.userId, 'u');
    expect(q.imageUrl, 'https://x/y.jpg');
    expect(q.caption, 'hello');
  });
}
