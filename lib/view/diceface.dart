import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DiceFace extends StatelessWidget {
  final int number;

  const DiceFace({required this.number});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      physics: const NeverScrollableScrollPhysics(),
      children: List.generate(9, (index) {
        final showDot = _dotPositions(number).contains(index);
        return Center(
          child: showDot
              ? const CircleAvatar(
            radius: 10,
            backgroundColor: Colors.white,
          )
              : const SizedBox(),
        );
      }),
    );
  }

  List<int> _dotPositions(int number) {
    switch (number) {
      case 1:
        return [4];
      case 2:
        return [0, 8];
      case 3:
        return [0, 4, 8];
      case 4:
        return [0, 2, 6, 8];
      case 5:
        return [0, 2, 4, 6, 8];
      case 6:
        return [0, 3, 6, 2, 5, 8];
      default:
        return [];
    }
  }
}
