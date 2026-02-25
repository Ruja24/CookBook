import 'package:flutter/material.dart';
import 'how_to_play_screen.dart';
import '../data/levels.dart';
import '../game/game_session.dart';
import 'level_screen.dart';
import '../data/cart.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,

      appBar: AppBar(
        title: const Text('CookBook'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 165, 80, 65),
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          final h = constraints.maxHeight;

          final imageWidth = w * 0.85;
          final buttonWidth = w * 0.70;
          final buttonHeight = h * 0.1;
          final buttonFontSize = w * 0.1;
          final taglineFontSize = w * 0.06;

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

            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: w * 0.05,
                  vertical: h * 0.05,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Turn cooking into a game',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: taglineFontSize.clamp(16, 26),
                        fontWeight: FontWeight.w600,
                        color: Colors.white70,
                        letterSpacing: 1,
                      ),
                    ),

                    SizedBox(height: h * 0.02),

                    Container(
                      width: w * 0.7,
                      height: 3,
                      decoration: BoxDecoration(
                        color: Colors.white30,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),

                    SizedBox(height: h * 0.03),

                    Image.asset(
                      'images/home_screen.png',
                      width: imageWidth.clamp(200, 500),
                      fit: BoxFit.contain,
                    ),

                    SizedBox(height: h * 0.03),

                    SizedBox(
                      width: buttonWidth.clamp(200, 400),
                      height: buttonHeight.clamp(60, 80),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 165, 80, 65),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.black26, width: 2.5),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black,
                              blurRadius: 15,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),

                        child: TextButton(
                          onPressed: () {
                            Cart.clear();
                            Levels.reset();
                            GameSession.reset();

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const LevelScreen(levelIndex: 0),
                              ),
                            );
                          },

                          style: TextButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: Text(
                            'Start game',
                            style: TextStyle(
                              fontSize: buttonFontSize.clamp(18, 34),
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: h * 0.02),

                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HowToPlayScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'How to play',
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: (w * 0.05).clamp(14, 18),
                          letterSpacing: 1.0,
                        ),
                      ),
                    ),

                    SizedBox(height: h * 0.01),

                    Text(
                      'No progress yet — start your first game!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: (w * 0.04).clamp(12, 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
