import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/user_provider.dart';
import '../services/sound_service.dart';
import '../services/tts_service.dart';
import '../utils/app_colors.dart';
import '../widgets/bouncy_button.dart';
import '../widgets/elephant_guide.dart';
import 'math_menu_screen.dart';
import 'shapes_menu_screen.dart';
import 'colors_menu_screen.dart';
import 'games_menu_screen.dart';
import 'rewards_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final SoundService _soundService = SoundService();
  final TtsService _ttsService = TtsService();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _soundService.startBackgroundMusic(context);
      _ttsService.init().then((_) {
        _ttsService.speak(context, "¡Hola! Soy tu amigo el elefante. ¡Vamos a aprender juntos!");
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);

    return Scaffold(
      body: Stack(
        children: [
          Container(decoration: const BoxDecoration(gradient: AppColors.mainGradient)),
          ..._buildDecorativeElements(),
          
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildTopBar(userProvider),
                  const SizedBox(height: 10),
                  ElephantGuide(message: "¡Hola ${userProvider.name}! ¡Elige un juego!"),
                  const SizedBox(height: 20),
                  _buildMainMenu(context),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildDecorativeElements() {
    return [
      Positioned(top: -50, right: -50, child: _cloud(150)),
      Positioned(top: 150, left: -30, child: _cloud(100)),
      Positioned(bottom: 50, left: 20, child: const Text('🎈', style: TextStyle(fontSize: 40))
        .animate(onPlay: (c) => c.repeat()).moveY(begin: 0, end: -30, duration: 3.seconds)),
      Positioned(bottom: 120, right: 30, child: const Text('✨', style: TextStyle(fontSize: 30))
        .animate(onPlay: (c) => c.repeat()).scale(begin: const Offset(0.5, 0.5), end: const Offset(1.2, 1.2), duration: 2.seconds)),
    ];
  }

  Widget _cloud(double size) {
    return Icon(Icons.cloud, size: size, color: Colors.white.withOpacity(0.3))
        .animate(onPlay: (c) => c.repeat())
        .moveX(begin: -30, end: 30, duration: 5.seconds, curve: Curves.easeInOut);
  }

  Widget _buildTopBar(UserProvider user) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _statChip('⭐', '${user.stars}', AppColors.yellow),
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white, size: 35),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const SettingsScreen())),
          ),
        ],
      ),
    );
  }

  Widget _statChip(String emoji, String val, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 8),
          Text(val, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  Widget _buildMainMenu(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          BouncyButton(
            text: '🔢 MATEMÁTICAS',
            color: AppColors.orange,
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const MathMenuScreen())),
          ),
          BouncyButton(
            text: '🟦 FORMAS',
            color: AppColors.pink,
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const ShapesMenuScreen())),
          ),
          BouncyButton(
            text: '🎨 COLORES',
            color: AppColors.purple,
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const ColorsMenuScreen())),
          ),
          BouncyButton(
            text: '🎮 JUEGOS',
            color: AppColors.green,
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const GamesMenuScreen())),
          ),
          BouncyButton(
            text: '📈 PROGRESO',
            color: AppColors.deepBlue,
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const RewardsScreen())),
          ),
        ],
      ),
    );
  }
}
