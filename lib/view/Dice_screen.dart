import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:audioplayers/audioplayers.dart';
import '../controller/controller_dice.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen>
    with SingleTickerProviderStateMixin {
  final DiceController controller = Get.find<DiceController>();
  late AnimationController _animController;
  late Animation<Offset> _slideInAnim;
  late Animation<Offset> _slideOutAnim;
  final AudioPlayer _audioPlayer = AudioPlayer();

  int _currentDice = 1;
  int _previousDice = 1;
  bool _isAnimating = false;

  @override
  void initState() {
    super.initState();
    _currentDice = controller.currentDisplayNumber.value;
    _previousDice = _currentDice;

    _animController = AnimationController(
      duration: const Duration(milliseconds: 350),
      vsync: this,
    );

    // New page slides in from right to center
    _slideInAnim =
        Tween<Offset>(begin: const Offset(1.0, 0.0), end: Offset.zero).animate(
          CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
        );

    // Old page slides out from center to left
    _slideOutAnim =
        Tween<Offset>(begin: Offset.zero, end: const Offset(-1.0, 0.0)).animate(
          CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
        );

    // Listen to dice changes
    ever(controller.currentDisplayNumber, (newDice) {
      if (!_isAnimating && newDice != _currentDice) {
        _animateToDice(newDice);
      }
    });
  }

  void _animateToDice(int newDice) async {
    // Trigger vibration
    HapticFeedback.mediumImpact();

    // Play dice rolling sound
    await _audioPlayer.play(AssetSource('diceroll.mp3'));

    setState(() {
      _previousDice = _currentDice;
      _currentDice = newDice;
      _isAnimating = true;
    });

    _animController.reset();
    await _animController.forward();

    setState(() {
      _isAnimating = false;
    });
  }

  @override
  void dispose() {
    _animController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: controller.rollDice,
        child: Stack(
          children: [
            // Previous (outgoing) page - slides to left
            if (_isAnimating)
              SlideTransition(
                position: _slideOutAnim,
                child: _buildDiceFace(_previousDice),
              ),
            // Current (incoming) page - slides from right
            _isAnimating
                ? SlideTransition(
                    position: _slideInAnim,
                    child: _buildDiceFace(_currentDice),
                  )
                : _buildDiceFace(_currentDice),
          ],
        ),
      ),
    );
  }

  Widget _buildDiceFace(int dice) {
    return Container(
      color: _bgColor(dice),
      child: Stack(
        children: [
          if (dice == 1 || dice == 3 || dice == 5) _dot(Alignment.center),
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
        padding: EdgeInsets.only(top: 300, bottom: 300, left: 100, right: 100),
        child: CircleAvatar(radius: 25, backgroundColor: Colors.white),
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
