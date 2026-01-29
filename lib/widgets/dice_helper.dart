import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ScreenContent extends StatelessWidget {
  final int dice;
  const ScreenContent({required this.dice});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _bgColor(dice),
      child: Stack(
        children: [
          if (dice == 1 || dice == 3 || dice == 5)
            _dot(Alignment.center),

          if (dice >= 2) _dot(Alignment.topLeft),
          if (dice >= 2) _dot(Alignment.bottomRight),

          if (dice >= 4) _dot(Alignment.topRight),
          if (dice >= 4) _dot(Alignment.bottomLeft),

          if (dice == 6) _dot(Alignment.centerLeft),
          if (dice == 6) _dot(Alignment.centerRight),
        ],
      ),
    );
  }

  static Widget _dot(Alignment alignment) {
    return Align(
      alignment: alignment,
      child: const Padding(
        padding: EdgeInsets.only(
          top: 300,
          bottom: 300,
          left: 100,
          right: 100,
        ),
        child: CircleAvatar(
          radius: 25,
          backgroundColor: Colors.white,
        ),
      ),
    );
  }

  static Color _bgColor(int dice) {
    switch (dice) {
      case 1:
        return Colors.red;
      case 2:
        return Colors.blue;
      case 3:
        return Colors.green;
      case 4:
        return Colors.purple;
      case 5:
        return Colors.orange;
      default:
        return Colors.teal;
    }
  }
}
