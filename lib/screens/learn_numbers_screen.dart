import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/app_colors.dart';
import '../services/tts_service.dart';
import '../widgets/elephant_guide.dart';

class LearnNumbersScreen extends StatefulWidget {
  const LearnNumbersScreen({super.key});

  @override
  State<LearnNumbersScreen> createState() => _LearnNumbersScreenState();
}

class _LearnNumbersScreenState extends State<LearnNumbersScreen> {
  int _currentNumber = 1;
  final TtsService _ttsService = TtsService();

  void _nextNumber() {
    if (_currentNumber < 100) {
      setState(() {
        _currentNumber++;
      });
      _ttsService.speak(context, _currentNumber.toString());
    }
  }

  void _prevNumber() {
    if (_currentNumber > 1) {
      setState(() {
        _currentNumber--;
      });
      _ttsService.speak(context, _currentNumber.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('APRENDE NÚMEROS', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: AppColors.lightBlue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.mainGradient),
        child: Column(
          children: [
            const SizedBox(height: 20),
            ElephantGuide(message: "¡Este es el número $_currentNumber!", autoSpeak: false),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _navButton(Icons.arrow_back_ios, _prevNumber),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: () => _ttsService.speak(context, _currentNumber.toString()),
                  child: Container(
                    height: 200,
                    width: 200,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))],
                      border: Border.all(color: AppColors.yellow, width: 8),
                    ),
                    child: Center(
                      child: Text(
                        '$_currentNumber',
                        style: const TextStyle(fontSize: 100, fontWeight: FontWeight.bold, color: Colors.blueAccent),
                      ).animate(key: ValueKey(_currentNumber)).scale(duration: 400.ms, curve: Curves.elasticOut),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                _navButton(Icons.arrow_forward_ios, _nextNumber),
              ],
            ),
            const SizedBox(height: 40),
            _buildCountingVisuals(),
            const Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _navButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
        child: Icon(icon, size: 40, color: AppColors.deepBlue),
      ),
    );
  }

  Widget _buildCountingVisuals() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: List.generate(
        _currentNumber > 20 ? 20 : _currentNumber, // Limit to 20 for display
        (index) => const Text('🍎', style: TextStyle(fontSize: 30))
            .animate()
            .scale(delay: (index * 50).ms, duration: 300.ms),
      ),
    );
  }
}
