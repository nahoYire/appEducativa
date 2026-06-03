import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CONFIGURACIÓN', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: AppColors.deepBlue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: const Column(
          children: [
            ListTile(
              leading: Icon(Icons.info_outline, size: 30, color: AppColors.green),
              title: Text('Modo Silencioso', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              subtitle: Text('La aplicación está optimizada para ser ligera y silenciosa.'),
            ),
            Divider(),
            Spacer(),
            Text('MiniMath v1.2.0', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
