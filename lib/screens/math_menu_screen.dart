import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/bouncy_button.dart';
import '../widgets/elephant_guide.dart';
import 'learn_numbers_screen.dart';
import 'numbers_quiz_screen.dart';
import 'math_operations_screen.dart';

class MathMenuScreen extends StatelessWidget {
  const MathMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MATEMÁTICAS', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: AppColors.orange,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.mainGradient),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const ElephantGuide(message: "¿Qué quieres practicar hoy?"),
              const SizedBox(height: 20),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    BouncyButton(
                      text: '📚 APRENDE NÚMEROS',
                      color: AppColors.lightBlue,
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const LearnNumbersScreen())),
                    ),
                    BouncyButton(
                      text: '🎯 JUEGO DE NÚMEROS',
                      color: AppColors.yellow,
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const NumbersQuizScreen())),
                    ),
                    BouncyButton(
                      text: '➕ SUMA',
                      color: AppColors.green,
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const MathOperationsScreen(type: OperationType.addition))),
                    ),
                    BouncyButton(
                      text: '➖ RESTA',
                      color: AppColors.pink,
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const MathOperationsScreen(type: OperationType.subtraction))),
                    ),
                    BouncyButton(
                      text: '✖️ MULTIPLICACIÓN',
                      color: AppColors.purple,
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const MathOperationsScreen(type: OperationType.multiplication))),
                    ),
                    BouncyButton(
                      text: '➗ DIVISIÓN',
                      color: AppColors.deepBlue,
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const MathOperationsScreen(type: OperationType.division))),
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
