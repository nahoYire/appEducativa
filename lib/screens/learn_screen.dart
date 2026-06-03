import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('¡Vamos a Aprender!'),
        backgroundColor: AppColors.orange,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildLearnCard(
            context,
            'Tablas de Multiplicar',
            'Repasa las tablas del 1 al 10.',
            Icons.grid_on,
            AppColors.yellow,
            () => _showTables(context),
          ),
          const SizedBox(height: 15),
          _buildLearnCard(
            context,
            'Reglas de la Suma',
            'Aprende a sumar cantidades grandes.',
            Icons.add_circle,
            AppColors.green,
            () {},
          ),
          const SizedBox(height: 15),
          _buildLearnCard(
            context,
            'Figuras Geométricas',
            'Conoce el cuadrado, círculo y más.',
            Icons.category,
            AppColors.purple,
            () {},
          ),
        ],
      ),
    );
  }

  Widget _buildLearnCard(BuildContext context, String title, String desc, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 5,
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(20),
        leading: CircleAvatar(
          radius: 30,
          backgroundColor: color,
          child: Icon(icon, size: 30, color: Colors.white),
        ),
        title: Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        subtitle: Text(desc),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }

  void _showTables(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.9,
          expand: false,
          builder: (context, scrollController) {
            return Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Text('Tablas de Multiplicar', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                ),
                Expanded(
                  child: ListView.builder(
                    controller: scrollController,
                    itemCount: 10,
                    itemBuilder: (context, tableIndex) {
                      int table = tableIndex + 1;
                      return ExpansionTile(
                        title: Text('Tabla del $table', style: const TextStyle(fontWeight: FontWeight.bold)),
                        children: List.generate(10, (i) {
                          int val = i + 1;
                          return ListTile(
                            title: Text('$table × $val = ${table * val}', textAlign: TextAlign.center),
                          );
                        }),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
