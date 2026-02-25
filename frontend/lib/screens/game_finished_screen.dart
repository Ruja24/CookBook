import 'package:flutter/material.dart';
import '../game/game_session.dart';
import '../widgets/game_app_bar.dart';
import 'home_screen.dart';

class GameFinishedScreen extends StatelessWidget {
  const GameFinishedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: GameAppBar(
        title: 'Finished!',
        showExit: true,
        onExit: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const HomeScreen()),
            (route) => false,
          );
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
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Demo complete!\n\n'
              'Total stars: ${GameSession.totalStars}\n\n'
              'Next step: submit score to backend leaderboard.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }
}
