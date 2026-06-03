import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../utils/app_colors.dart';
import 'home_screen.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  final int total;
  final bool isPractice;
  final bool isDailyChallenge;

  const ResultScreen({
    super.key, 
    required this.score, 
    required this.total,
    this.isPractice = false,
    this.isDailyChallenge = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isDailyChallenge && score >= total * 0.7) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Provider.of<UserProvider>(context, listen: false).completeDailyChallenge();
      });
    }
    double percentage = score / total;
    String message = percentage >= 0.8 ? '¡Increíble!' : percentage >= 0.5 ? '¡Muy bien!' : '¡Sigue practicando!';
    
    return Scaffold(
      backgroundColor: AppColors.lightBlue,
      body: Stack(
        children: [
          if (percentage >= 0.7)
            const Center(
              child: Text('🎉✨🎊', style: TextStyle(fontSize: 100)),
            ).animate().fadeOut(delay: 2000.ms),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    percentage >= 0.8 ? '🏆' : percentage >= 0.5 ? '⭐' : '📚',
                    style: const TextStyle(fontSize: 100),
                  ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
                  const SizedBox(height: 20),
                  Text(
                    message,
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ).animate().fadeIn(delay: 300.ms),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        const Text('Tu Puntaje', style: TextStyle(fontSize: 18, color: Colors.grey)),
                        Text(
                          '$score / $total',
                          style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppColors.black),
                        ),
                        if (!isPractice) ...[
                          const Divider(),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.star, color: AppColors.yellow),
                              const SizedBox(width: 5),
                              Text('+${score * 5} Estrellas', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ]
                      ],
                    ),
                  ).animate().slideY(begin: 0.2, delay: 500.ms),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const HomeScreen()),
                        (route) => false,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.green,
                      minimumSize: const Size(double.infinity, 60),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                    child: const Text(
                      'Volver al Inicio',
                      style: TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
