import 'package:flutter/material.dart';
import 'dart:async';
import 'dashBoard.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  double _logoSize = 100;

  @override
  void initState() {
    super.initState();

    // Animate logo size
    Timer(const Duration(milliseconds: 100), () {
      setState(() {
        _logoSize = 200; // grow logo
      });
    });

    // Navigate to dashboard after 3 seconds
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => dashBoardScreen(),
          ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue, // splash screen background
      body: Center(
        child: AnimatedContainer(
          duration: const Duration(seconds: 2),
          width: _logoSize,
          height: _logoSize,
          child: Image.asset(
            "Assets/logo.png", // your logo
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
