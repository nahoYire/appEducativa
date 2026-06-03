import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../utils/app_colors.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('TIENDA DE PREMIOS', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: AppColors.orange,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.mainGradient),
        child: Column(
          children: [
            _balanceHeader(user),
            Expanded(
              child: GridView.count(
                padding: const EdgeInsets.all(20),
                crossAxisCount: 2,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                children: [
                  _shopItem(context, user, '🐘', 'Elefante (Base)', 0),
                  _shopItem(context, user, '🦁', 'Amigo León', 100),
                  _shopItem(context, user, '🦒', 'Amiga Jirafa', 150),
                  _shopItem(context, user, '🐼', 'Oso Panda', 200),
                  _shopItem(context, user, '🦊', 'Zorro Astuto', 250),
                  _shopItem(context, user, '🐯', 'Tigre Valiente', 300),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _balanceHeader(UserProvider user) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('💎', style: TextStyle(fontSize: 30)),
          const SizedBox(width: 10),
          Text('${user.coins}', style: const TextStyle(fontSize: 35, fontWeight: FontWeight.bold, color: AppColors.orange)),
          const SizedBox(width: 10),
          const Text('MONEDAS', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _shopItem(BuildContext context, UserProvider user, String emoji, String name, int price) {
    bool isUnlocked = user.unlockedItems.contains(emoji);
    bool isCurrent = user.currentCompanion == emoji;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white, 
        borderRadius: BorderRadius.circular(20), 
        border: Border.all(color: isCurrent ? Colors.green : AppColors.orange, width: 3)
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 50)),
          const SizedBox(height: 5),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold), textAlign: TextAlign.center),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () {
              if (isUnlocked) {
                user.setCompanion(emoji);
              } else if (user.coins >= price) {
                user.spendCoins(price);
                user.unlockItem(emoji);
                user.setCompanion(emoji);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('¡Has desbloqueado a $name!')));
              } else {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('¡No tienes suficientes monedas!')));
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              decoration: BoxDecoration(
                color: isCurrent ? Colors.green : (isUnlocked ? Colors.blue : (user.coins >= price ? AppColors.green : Colors.grey)), 
                borderRadius: BorderRadius.circular(15)
              ),
              child: Text(
                isCurrent ? 'USANDO' : (isUnlocked ? 'USAR' : '💎 $price'), 
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
              ),
            ),
          ),
        ],
      ),
    );
  }
}
