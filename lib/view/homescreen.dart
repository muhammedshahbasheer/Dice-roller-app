import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/controller_dice.dart';
import 'Dice_screen.dart';

class Homescreen extends StatelessWidget {
  Homescreen({super.key});

  final DiceController controller = Get.put(DiceController(), permanent: true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          controller.rollDice();
          Get.to(
            () => const ResultScreen(),
            transition: Transition.rightToLeft,
            duration: const Duration(milliseconds: 300),
          );
        },
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 🎲 App title
              const Text(
                'DICE ROLLER',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 40),

              // 🎯 Dice button
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
                width: 100,
                height: 100,
                decoration: const BoxDecoration(
                  color: Color(0xff554F4F),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(Icons.casino, color: Colors.white, size: 40),
                ),
              ),

              const SizedBox(height: 30),

              // 👉 Hint text
              const Text(
                'Tap to Roll',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
