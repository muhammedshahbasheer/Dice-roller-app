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
      body: Container(
        // 🎨 Modern vibrant gradient background
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFFD200), Color(0xFFF7971E)],
          ),
        ),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            controller.rollDice();
            Get.to(
                  () => const ResultScreen(),
              transition: Transition.cupertino, // Smoother transition
              duration: const Duration(milliseconds: 400),
            );
          },
          child: Stack(
            children: [
              // 🌫️ Subtle background decoration
              Positioned(
                top: -50,
                right: -50,
                child: CircleAvatar(
                  radius: 100,
                  backgroundColor: Colors.white.withOpacity(0.1),
                ),
              ),

              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // 🎲 Modern Title with Shadow
                    Text(
                      'DICE ROLLER',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 4,
                        color: Colors.black.withOpacity(0.8),
                        shadows: [
                          Shadow(
                            color: Colors.white.withOpacity(0.5),
                            offset: const Offset(2, 2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 60),

                    // 🎯 The Interactive Dice Button
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF333333),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                          BoxShadow(
                            color: Colors.orange.withOpacity(0.5),
                            blurRadius: 40,
                            spreadRadius: -10,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.casino,
                        color: Colors.white,
                        size: 80,
                      ),
                    ),

                    const SizedBox(height: 40),

                    // 👉 Animated-style Hint
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Text(
                        'TAP ANYWHERE TO ROLL',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}