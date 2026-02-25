import 'package:flutter/material.dart';
import '../screens/shop_screen.dart';
import '../screens/checkout_screen.dart';
import '../data/levels.dart';
import '../screens/level_screen.dart';

class GameBottomNav extends StatelessWidget {
  final int activeIndex;

  const GameBottomNav({super.key, required this.activeIndex});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: activeIndex, // highlights the current tab
      selectedItemColor: Colors.black,
      unselectedItemColor: Colors.black54,

      onTap: (index) {
        if (index == activeIndex) return;

        if (index == 0) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ShopScreen()),
          );
        } else if (index == 1 && activeIndex != 1) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => LevelScreen(levelIndex: Levels.currentIndex),
            ),
          );
        } else if (index == 2) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CheckoutScreen()),
          );
        }
      },

      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.money), label: 'Shop'),
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Task'),
        BottomNavigationBarItem(icon: Icon(Icons.payment), label: 'Checkout'),
      ],
    );
  }
}
