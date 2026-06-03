import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../utils/app_colors.dart';

class ParentsScreen extends StatelessWidget {
  const ParentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    double accuracy = userProvider.totalQuestionsSolved > 0 
        ? (userProvider.correctAnswers / userProvider.totalQuestionsSolved) * 100 
        : 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel de Padres'),
        backgroundColor: AppColors.purple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Progreso de tu hijo/a',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            _buildStatCard(
              'Precisión General', 
              '${accuracy.toStringAsFixed(1)}%', 
              Icons.check_circle, 
              AppColors.green
            ),
            const SizedBox(height: 15),
            _buildStatCard(
              'Ejercicios Completados', 
              '${userProvider.totalQuestionsSolved}', 
              Icons.assignment, 
              AppColors.lightBlue
            ),
            const SizedBox(height: 15),
            _buildStatCard(
              'Nivel Alcanzado', 
              '${userProvider.level}', 
              Icons.trending_up, 
              AppColors.orange
            ),
            const Spacer(),
            const Card(
              color: Colors.amberAccent,
              child: Padding(
                padding: EdgeInsets.all(15.0),
                child: Row(
                  children: [
                    Icon(Icons.lightbulb, color: Colors.orange),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Consejo: Practica 10 minutos al día para mejorar el cálculo mental.',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: Text(
          value,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color),
        ),
      ),
    );
  }
}
