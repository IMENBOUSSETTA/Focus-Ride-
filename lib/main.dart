import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:pcdP/login_screen.dart';
import 'package:pcdP/onboard.dart';
import 'package:pcdP/signup_screen.dart';
import 'package:pcdP/home_screen.dart';
import 'package:pcdP/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // <-- il manque ça chez toi
  );
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PCDD App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/onboard',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/home': (context) => const HomeScreen(),
        '/onboard': (context) => const Onboard(),
        
      },
    );
  }
}
