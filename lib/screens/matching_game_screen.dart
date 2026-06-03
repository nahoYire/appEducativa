import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_colors.dart';
import '../providers/user_provider.dart';
import '../services/sound_service.dart';
import '../services/tts_service.dart';

class MatchingGameScreen extends StatefulWidget {
  const MatchingGameScreen({super.key});

  @override
  State<MatchingGameScreen> createState() => _MatchingGameScreenState();
}

class _MatchingGameScreenState extends State<MatchingGameScreen> {
  final Map<String, String> _data = {
    '🍎': 'Rojo',
    '☀️': 'Amarillo',
    '🥦': 'Verde',
    '🦋': 'Azul',
  };

  late List<String> _leftItems;
  late List<String> _rightItems;
  final Map<String, bool> _matched = {};

  @override
  void initState() {
    super.initState();
    _leftItems = _data.keys.toList()..shuffle();
    _rightItems = _data.values.toList()..shuffle();
    TtsService().speak(context, "¡Relaciona cada objeto con su nombre!");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("RELACIONA"), backgroundColor: AppColors.purple),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.mainGradient),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _leftItems.map((item) {
                return Draggable<String>(
                  data: item,
                  feedback: _itemBox(item, isDragging: true),
                  childWhenDragging: _itemBox(item, opacity: 0.5),
                  child: _matched[item] == true ? _itemBox('✅') : _itemBox(item),
                );
              }).toList(),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _rightItems.map((target) {
                return DragTarget<String>(
                  onAccept: (receivedItem) {
                    if (_data[receivedItem] == target) {
                      setState(() {
                        _matched[receivedItem] = true;
                      });
                      SoundService().playCorrect(context);
                      if (_matched.length == _data.length) {
                        Provider.of<UserProvider>(context, listen: false).addStars(15);
                        _showWin();
                      }
                    } else {
                      SoundService().playWrong(context);
                    }
                  },
                  builder: (context, candidateData, rejectedData) {
                    bool isMatched = _matched.entries.any((e) => e.value && _data[e.key] == target);
                    return _targetBox(target, isMatched: isMatched);
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  void _showWin() {
    showDialog(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text("¡EXCELENTE!"),
        content: const Text("Relacionaste todo correctamente. 🌟 +15"),
        actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text("OK"))],
      ),
    ).then((_) => Navigator.pop(context));
  }

  Widget _itemBox(String text, {bool isDragging = false, double opacity = 1.0}) {
    return Opacity(
      opacity: opacity,
      child: Container(
        height: 80, width: 80,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)]),
        child: Center(child: Text(text, style: const TextStyle(fontSize: 40))),
      ),
    );
  }

  Widget _targetBox(String text, {bool isMatched = false}) {
    return Container(
      height: 80, width: 120,
      decoration: BoxDecoration(
        color: isMatched ? Colors.green : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.blue, width: 2),
      ),
      child: Center(child: Text(text, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: isMatched ? Colors.white : Colors.black))),
    );
  }
}
