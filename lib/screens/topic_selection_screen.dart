import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'game_screen.dart';

import '../services/math_logic_service.dart';

class TopicSelectionScreen extends StatelessWidget {
  final bool isPractice;
  const TopicSelectionScreen({super.key, this.isPractice = false});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> topics = [
      {'name': 'Sumas', 'color': AppColors.green, 'icon': Icons.add, 'type': MathTopic.addition},
      {'name': 'Restas', 'color': AppColors.orange, 'icon': Icons.remove, 'type': MathTopic.subtraction},
      {'name': 'Multiplicaciones', 'color': AppColors.yellow, 'icon': Icons.close, 'type': MathTopic.multiplication},
      {'name': 'Divisiones', 'color': AppColors.purple, 'icon': Icons.horizontal_rule, 'type': MathTopic.division},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(isPractice ? 'Práctica Libre' : 'Elige un Tema'),
        backgroundColor: AppColors.lightBlue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
          ),
          itemCount: topics.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => GameScreen(
                      topicName: topics[index]['name'],
                      topic: topics[index]['type'],
                      isPractice: isPractice,
                    ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: topics[index]['color'],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(topics[index]['icon'], size: 50, color: Colors.white),
                    const SizedBox(height: 10),
                    Text(
                      topics[index]['name'],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
