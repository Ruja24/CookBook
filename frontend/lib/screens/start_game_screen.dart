import 'package:flutter/material.dart';
import '../widgets/game_bottom_nav.dart';
import '../widgets/game_app_bar.dart';
import 'home_screen.dart';
import '../data/levels.dart';

class StartGameScreen extends StatelessWidget {
  const StartGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Levels.currentIndex = 0;
    return Scaffold(
      backgroundColor: Colors.transparent,

      appBar: GameAppBar(
        title: 'Level 1',
        showExit: true,
        onExit: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
            (route) => false, // removes everything before Home
          );
        },
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          final h = constraints.maxHeight;

          return Container(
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
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: h),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: w * 0.05,
                      vertical: h * 0.03,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          'images/level_1.png',
                          width: (w * 0.9).clamp(200, 520),
                          fit: BoxFit.contain,
                        ),

                        SizedBox(height: h * 0.03),

                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Bolognaise',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: (w * 0.06).clamp(18, 24),
                              fontWeight: FontWeight.w700,
                            ),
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
                          child: const Text(
                            '• 300g Minced meat\n'
                            '• 200g Pasta\n'
                            '• 1 Garlic clove\n'
                            '• 1 Onion\n\n'
                            ' BUDGET = 12€\n'
                            '\n'
                            'Remember: Find the cheapest way to buy all the ingredients.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                              height: 1.4,
                            ),
                          ),
                        ),

                        const Spacer(),

                        const Text(
                          'Stay within your budget!',
                          style: TextStyle(color: Colors.white54),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),

      bottomNavigationBar: const GameBottomNav(activeIndex: 1),
    );
  }
}
