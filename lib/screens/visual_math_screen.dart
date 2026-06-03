import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:math';
import '../utils/app_colors.dart';
import 'result_screen.dart';

class VisualMathScreen extends StatefulWidget {
  const VisualMathScreen({super.key});

  @override
  State<VisualMathScreen> createState() => _VisualMathScreenState();
}

class _VisualMathScreenState extends State<VisualMathScreen> {
  late int num1;
  late int num2;
  late int correctAnswer;
  late List<int> options;
  final String objectEmoji = ['🎁', '🍎', '⭐', '🎈', '🦆'][Random().nextInt(5)];

  @override
  void initState() {
    super.initState();
    _generateLevel();
  }

  void _generateLevel() {
    setState(() {
      num1 = Random().nextInt(5) + 1;
      num2 = Random().nextInt(4) + 1;
      correctAnswer = num1 + num2;
      
      options = [correctAnswer];
      while (options.length < 3) {
        int opt = Random().nextInt(10) + 1;
        if (!options.contains(opt)) options.add(opt);
      }
      options.shuffle();
    });
  }

  void _checkAnswer(int answer) {
    if (answer == correctAnswer) {
      // Success effect would go here
      if (Random().nextBool()) {
         _generateLevel(); // Next level
      } else {
         Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ResultScreen(score: 10, total: 10)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.mainGradient),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              const Spacer(),
              _buildGameBoard(),
              const Spacer(),
              _buildOptions(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.white, size: 40),
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            '¡APRENDE A SUMAR!',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const Text('🦁', style: TextStyle(fontSize: 40)),
        ],
      ),
    );
  }

  Widget _buildGameBoard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: AppColors.orange, width: 8),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('$num1', style: const TextStyle(fontSize: 80, fontWeight: FontWeight.bold, color: AppColors.pink)),
              const Text(' + ', style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold)),
              Text('$num2', style: const TextStyle(fontSize: 80, fontWeight: FontWeight.bold, color: AppColors.lightBlue)),
              const Text(' = ?', style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold)),
            ],
          ),
          const Divider(thickness: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildObjectGroup(num1, AppColors.pink),
              _buildObjectGroup(num2, AppColors.lightBlue),
            ],
          ),
        ],
      ),
    ).animate().slideY(begin: 0.1, duration: 500.ms);
  }

  Widget _buildObjectGroup(int count, Color color) {
    return Container(
      padding: const EdgeInsets.all(10),
      width: 140,
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 5,
        runSpacing: 5,
        children: List.generate(count, (index) => 
          Text(objectEmoji, style: const TextStyle(fontSize: 35))
          .animate().shake(delay: (index * 100).ms)
        ),
      ),
    );
  }

  Widget _buildOptions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: options.map((opt) => 
        GestureDetector(
          onTap: () => _checkAnswer(opt),
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: [AppColors.green, AppColors.orange, AppColors.purple][options.indexOf(opt) % 3],
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white, width: 5),
              boxShadow: const [BoxShadow(color: Colors.black26, offset: Offset(0, 5), blurRadius: 5)],
            ),
            child: Center(
              child: Text('$opt', style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.white)),
            ),
          ),
        ).animate().scale(delay: 200.ms)
      ).toList(),
    );
  }
}
