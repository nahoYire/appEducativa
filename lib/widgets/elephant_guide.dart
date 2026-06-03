import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../services/tts_service.dart';
import '../providers/user_provider.dart';

class ElephantGuide extends StatefulWidget {
  final String message;
  final bool autoSpeak;

  const ElephantGuide({
    super.key,
    required this.message,
    this.autoSpeak = true,
  });

  @override
  State<ElephantGuide> createState() => _ElephantGuideState();
}

class _ElephantGuideState extends State<ElephantGuide> {
  @override
  void initState() {
    super.initState();
    if (widget.autoSpeak) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        TtsService().speak(context, widget.message);
      });
    }
  }

  @override
  void didUpdateWidget(ElephantGuide oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.autoSpeak && widget.message != oldWidget.message) {
      TtsService().speak(context, widget.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context);

    return Column(
      children: [
        GestureDetector(
          onTap: () => TtsService().speak(context, widget.message),
          child: Container(
            height: 150,
            width: 150,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.lightBlueAccent, width: 5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 2,
                )
              ],
            ),
            child: Center(
              child: Text(
                user.currentCompanion,
                style: const TextStyle(fontSize: 80),
              ),
            ),
          ).animate(onPlay: (c) => c.repeat(reverse: true))
           .scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1), duration: 1000.ms)
           .rotate(begin: -0.05, end: 0.05, duration: 1000.ms),
        ),
        const SizedBox(height: 15),
        Container(
          padding: const EdgeInsets.all(15),
          margin: const EdgeInsets.symmetric(horizontal: 40),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
          ),
          child: Text(
            widget.message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
          ),
        ).animate().fadeIn().slideY(begin: 0.2),
      ],
    );
  }
}
