import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/app_colors.dart';
import '../models/question_model.dart';
import '../services/math_logic_service.dart';
import '../providers/user_provider.dart';
import '../services/sound_service.dart';
import 'result_screen.dart';

class GameScreen extends StatefulWidget {
  final String topicName;
  final MathTopic topic;
  final bool isPractice;
  final bool isDailyChallenge;

  const GameScreen({
    super.key,
    required this.topicName,
    required this.topic,
    this.isPractice = false,
    this.isDailyChallenge = false,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final MathLogicService _mathService = MathLogicService();
  final SoundService _soundService = SoundService();
  late Question _currentQuestion;
  int _questionCounter = 0;
  int _score = 0;
  int _totalQuestions = 10;
  int _secondsRemaining = 15;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _generateNewQuestion();
    if (!widget.isPractice) {
      _startTimer();
    }
  }

  void _startTimer() {
    _secondsRemaining = 15;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_secondsRemaining > 0) {
          _secondsRemaining--;
        } else {
          _soundService.playWrong();
          _nextQuestion(false);
        }
      });
    });
  }

  void _generateNewQuestion() {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    _currentQuestion = _mathService.generateQuestion(widget.topic, userProvider.level);
  }

  void _nextQuestion(bool wasCorrect) {
    if (wasCorrect) {
      _score++;
      _soundService.playCorrect();
    } else {
      _soundService.playWrong();
    }
    
    if (_questionCounter < _totalQuestions - 1) {
      setState(() {
        _questionCounter++;
        _generateNewQuestion();
        if (!widget.isPractice) _startTimer();
      });
    } else {
      _timer?.cancel();
      _finishGame();
    }
  }

  void _finishGame() {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    if (!widget.isPractice) {
      userProvider.addStars(_score * 5); // 5 stars per correct answer
      userProvider.addCoins(_score * 2); // 2 coins per correct answer
      userProvider.addStats(_totalQuestions, _score);
    }
    
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          score: _score,
          total: _totalQuestions,
          isPractice: widget.isPractice,
          isDailyChallenge: widget.isDailyChallenge,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('${widget.topicName}${widget.isPractice ? " (Práctica)" : ""}'),
        backgroundColor: AppColors.lightBlue,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          LinearProgressIndicator(
            value: (_questionCounter + 1) / _totalQuestions,
            backgroundColor: Colors.grey[200],
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.green),
            minHeight: 10,
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Pregunta: ${_questionCounter + 1}/$_totalQuestions', 
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                if (!widget.isPractice)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _secondsRemaining < 5 ? Colors.red[100] : AppColors.yellow.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.timer, color: _secondsRemaining < 5 ? Colors.red : Colors.orange),
                        const SizedBox(width: 5),
                        Text('$_secondsRemaining s', 
                          style: TextStyle(
                            fontSize: 18, 
                            fontWeight: FontWeight.bold,
                            color: _secondsRemaining < 5 ? Colors.red : Colors.black87
                          )),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const Spacer(),
          Center(
            child: Text(
              _currentQuestion.question,
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppColors.black),
            ).animate().scale(duration: 400.ms, curve: Curves.elasticOut),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            child: GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              childAspectRatio: 2,
              mainAxisSpacing: 15,
              crossAxisSpacing: 15,
              children: List.generate(_currentQuestion.options.length, (index) {
                return ElevatedButton(
                  onPressed: () => _nextQuestion(index == _currentQuestion.correctAnswerIndex),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: [AppColors.green, AppColors.orange, AppColors.purple, AppColors.yellow][index % 4],
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  child: Text(
                    _currentQuestion.options[index],
                    style: const TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ).animate().slideY(begin: 0.2, duration: (200 + index * 100).ms);
              }),
            ),
          ),
        ],
      ),
    );
  }
}
