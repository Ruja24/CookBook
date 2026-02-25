import 'package:flutter/material.dart';
import '../data/levels.dart';
import '../widgets/game_app_bar.dart';
import '../widgets/game_bottom_nav.dart';

class LevelScreen extends StatelessWidget {
  final int levelIndex;

  const LevelScreen({super.key, required this.levelIndex});

  @override
  Widget build(BuildContext context) {
    Levels.currentIndex = levelIndex;
    final level = Levels.current;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: GameAppBar(
        title: 'Level ${level.number}',
        showExit: true,
        onExit: () {
          Navigator.popUntil(context, (route) => route.isFirst);
        },
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 133, 41, 38),
              Color.fromARGB(255, 99, 29, 27),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                level.title,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white24),
                ),
                child: Text(
                  'BUDGET: €${level.budget.toStringAsFixed(2)}\n\n'
                  'Required ingredients:\n'
                  '${level.requirements.map((r) => r.minGrams == null ? '• ${r.productName}' : '• ${r.productName} (≥ ${r.minGrams}g)').join('\n')}\n\n'
                  'Go to Shop → buy items → Checkout → Cook.',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    height: 1.4,
                  ),
                ),
              ),
              const Spacer(),
              const Text(
                'Tip: Weighted products let you choose grams.',
                style: TextStyle(color: Colors.white54),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const GameBottomNav(activeIndex: 1), // Task tab
    );
  }
}
