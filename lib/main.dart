import 'package:flutter/material.dart';
import 'package:leone_cab_frontend/screens/home/home_screen.dart';
import 'screens/login/login_screen.dart';
import 'screens/register/register_screen.dart';
import 'screens/splash/splash_screen.dart';

void main() {
  runApp(const LeoneCabApp());
}

class LeoneCabApp extends StatelessWidget {
  const LeoneCabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: const SplashScreen(), // 👈 DEIN Launcher
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const HomeScreen(),
        '/login': (context) => LoginScreen(),
        '/register': (context) => const RegisterScreen(),
      },
    );
  }
}
