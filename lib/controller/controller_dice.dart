import 'dart:math';

import 'package:get/get.dart';

class DiceController extends GetxController {
  var diceNumber = 1.obs;
  var isRolling = false.obs;
  var currentDisplayNumber = 1.obs;

  void rollDice() async {
    if (isRolling.value) return; // Prevent multiple rolls at once

    isRolling.value = true;
    final random = Random();
    final finalResult = random.nextInt(6) + 1;

    // Show 3 intermediate random dice faces with slide animation
    for (int i = 0; i < 3; i++) {
      int intermediateValue = random.nextInt(6) + 1;
      currentDisplayNumber.value = intermediateValue;
      await Future.delayed(Duration(milliseconds: 300));
    }

    // Show final result
    currentDisplayNumber.value = finalResult;
    diceNumber.value = finalResult;
    isRolling.value = false;
  }
}
