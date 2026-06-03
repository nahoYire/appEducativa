import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/elephant_guide.dart';
import '../widgets/bouncy_button.dart';
import 'color_game_screen.dart';

class ColorsMenuScreen extends StatelessWidget {
  const ColorsMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> colorList = [
      {'name': 'Rojo', 'color': Colors.red},
      {'name': 'Azul', 'color': Colors.blue},
      {'name': 'Verde', 'color': Colors.green},
      {'name': 'Amarillo', 'color': Colors.yellow},
      {'name': 'Naranja', 'color': Colors.orange},
      {'name': 'Morado', 'color': Colors.purple},
      {'name': 'Rosa', 'color': Colors.pink},
      {'name': 'Blanco', 'color': Colors.white},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('COLORES', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: AppColors.purple,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.mainGradient),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const ElephantGuide(message: "¡Qué mundo tan colorido! Escoge un color para jugar."),
              const SizedBox(height: 20),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.2,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                  ),
                  itemCount: colorList.length,
                  itemBuilder: (context, index) {
                    return _colorCard(context, colorList[index]['name'], colorList[index]['color']);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _colorCard(BuildContext context, String name, Color color) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => ColorGameScreen(initialTarget: name))),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.white, width: 5),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)],
        ),
        child: Center(
          child: Text(
            name,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color == Colors.white ? Colors.black : Colors.white,
              shadows: color == Colors.white ? [] : [const Shadow(blurRadius: 2, offset: Offset(2, 2), color: Colors.black26)],
            ),
          ),
        ),
      ),
    );
  }
}
