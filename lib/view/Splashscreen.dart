import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'homescreen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      Get.off(() => Homescreen());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber,
      body: SizedBox.expand( // ✅ fills entire screen
        child: Image.asset(
          "assets/splash.jpg",
          fit: BoxFit.cover, // ✅ FULL SCREEN
        ),
      ),
    );
  }
}
