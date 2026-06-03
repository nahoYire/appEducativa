import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/user_provider.dart';
import '../utils/app_colors.dart';

import 'shop_screen.dart';
import '../widgets/bouncy_button.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('MI PROGRESO', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: AppColors.deepBlue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.mainGradient),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              _buildProfileHeader(user),
              const SizedBox(height: 30),
              _buildStatsGrid(user),
              const SizedBox(height: 20),
              BouncyButton(
                text: '🛒 IR A LA TIENDA',
                color: AppColors.orange,
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const ShopScreen())),
              ),
              const SizedBox(height: 30),
              _buildMedalsSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(UserProvider user) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: AppColors.lightBlue,
            child: Text('🐘', style: TextStyle(fontSize: 60)),
          ),
          const SizedBox(height: 15),
          Text(
            user.name,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.deepBlue),
          ),
          const SizedBox(height: 5),
          Text(
            'Nivel ${user.level}',
            style: const TextStyle(fontSize: 20, color: Colors.orange, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          LinearProgressIndicator(
            value: (user.stars % 50) / 50,
            backgroundColor: Colors.grey[200],
            color: AppColors.green,
            minHeight: 15,
            borderRadius: BorderRadius.circular(10),
          ),
          const SizedBox(height: 5),
          Text('${user.stars % 50} / 50 estrellas para el siguiente nivel'),
        ],
      ),
    );
  }

  Widget _buildStatsGrid(UserProvider user) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 1.5,
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      children: [
        _statCard('⭐', 'Estrellas', '${user.stars}', Colors.amber),
        _statCard('💎', 'Monedas', '${user.coins}', Colors.cyan),
        _statCard('✅', 'Correctas', '${user.correctAnswers}', Colors.green),
        _statCard('📝', 'Total', '${user.totalQuestionsSolved}', Colors.orange),
      ],
    );
  }

  Widget _statCard(String emoji, String title, String val, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.5), width: 3),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 30)),
          Text(val, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
          Text(title, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildMedalsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'MIS MEDALLAS',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 120,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _medal('🥇', 'Genio Suma'),
              _medal('🥈', 'Maestro Formas'),
              _medal('🥉', 'Colorido'),
              _medal('🏅', 'Principiante'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _medal(String emoji, String title) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 15),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 40)),
          Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
