import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class BouncyButton extends StatelessWidget {
  final String text;
  final Color color;
  final VoidCallback onPressed;
  final bool isAnimated;

  const BouncyButton({
    super.key,
    required this.text,
    required this.color,
    required this.onPressed,
    this.isAnimated = true,
  });

  @override
  Widget build(BuildContext context) {
    Widget button = GestureDetector(
      onTap: onPressed,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.5),
              offset: const Offset(0, 8),
              blurRadius: 0,
            ),
          ],
          border: Border.all(color: Colors.white, width: 4),
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [
                Shadow(offset: Offset(2, 2), blurRadius: 2, color: Colors.black26),
              ],
            ),
          ),
        ),
      ),
    );

    if (isAnimated) {
      return button
          .animate(onPlay: (controller) => controller.repeat(reverse: true))
          .scale(
            begin: const Offset(1, 1),
            end: const Offset(1.05, 1.05),
            duration: 800.ms,
            curve: Curves.easeInOut,
          );
    }
    return button;
  }
}
