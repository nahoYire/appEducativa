import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/elephant_guide.dart';
import '../widgets/bouncy_button.dart';
import 'shapes_game_screen.dart';

class ShapesMenuScreen extends StatelessWidget {
  const ShapesMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FORMAS', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: AppColors.pink,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.mainGradient),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const ElephantGuide(message: "¡Mira todas estas figuras!"),
              const SizedBox(height: 20),
              BouncyButton(
                text: '🎯 JUGAR A LAS FORMAS',
                color: AppColors.orange,
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const ShapesGameScreen())),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  padding: const EdgeInsets.all(20),
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  children: [
                    _shapeCard(context, 'Círculo', Colors.red, Icons.circle),
                    _shapeCard(context, 'Cuadrado', Colors.blue, Icons.square),
                    _shapeCard(context, 'Triángulo', Colors.green, Icons.change_history),
                    _shapeCard(context, 'Estrella', Colors.yellow, Icons.star),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _shapeCard(BuildContext context, String name, Color color, IconData icon) {
    return GestureDetector(
      onTap: () {
        // Voice feedback
        // Navigator to detail or game
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 80, color: color),
            const SizedBox(height: 10),
            Text(name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
