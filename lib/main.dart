import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'presentation/auth_gate.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const PhotoShareApp());
}

class PhotoShareApp extends StatelessWidget {
  const PhotoShareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mạng xã hội Ảnh',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.pink),
      darkTheme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.pink, brightness: Brightness.dark),
      home: const AuthGate(),
    );
  }
}
