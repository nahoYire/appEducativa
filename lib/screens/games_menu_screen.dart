import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/elephant_guide.dart';
import '../widgets/bouncy_button.dart';
import 'sequence_game_screen.dart';
import 'memory_game_screen.dart';
import 'matching_game_screen.dart';

class GamesMenuScreen extends StatelessWidget {
  const GamesMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('JUEGOS', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: AppColors.green,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.mainGradient),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const ElephantGuide(message: "¡Hora de divertirse!"),
              const SizedBox(height: 20),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    BouncyButton(
                      text: '🔢 SECUENCIAS',
                      color: AppColors.orange,
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const SequenceGameScreen())),
                    ),
                    BouncyButton(
                      text: '🧠 MEMORAMA',
                      color: AppColors.deepBlue,
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const MemoryGameScreen())),
                    ),
                    BouncyButton(
                      text: '🔗 RELACIONA',
                      color: AppColors.pink,
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const MatchingGameScreen())),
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
