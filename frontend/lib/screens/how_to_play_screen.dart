import 'package:flutter/material.dart';

class HowToPlayScreen extends StatelessWidget {
  const HowToPlayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,

      appBar: AppBar(
        title: const Text('How to Play'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 165, 80, 65),
        foregroundColor: Colors.black,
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

        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
          child: const Text(
            'CookBook is a trial game about shopping for ingredients and cooking lunch under a fixed budget.\n\n'
            'Goal\n'
            '• Complete all 10 levels (each level is a daily lunch challenge).\n'
            '• Collect as many points as possible by choosing the cheapest ingredient combination, minimizing waste, and managing your budget wisely.\n\n'
            'How to play\n'
            '1) Press Start to begin Level 1.\n'
            '2) Each level shows:\n'
            '   • a lunch to prepare\n'
            '   • a recipe with required ingredients (always available)\n'
            '   • a fixed daily budget\n'
            '3) Review the recipe, then enter the shop.\n'
            '4) Buy the ingredients you need to cook the lunch.\n\n'
            'Shopping & products\n'
            '• Ingredients are grouped into categories like fruits, vegetables, dairy, frozen products, meat, and fish.\n'
            '• Each product has a specific price and may belong to one or more categories.\n'
            '• Some ingredients exist in different forms (e.g., fresh priced per kilogram vs frozen sold in fixed packages).\n'
            '• Some products come in different package sizes. Choosing the right size can affect your score.\n\n'
            'Scoring depends on\n'
            '• Whether you bought all required ingredients\n'
            '• Whether you stayed within the budget\n'
            '• How much money you have left after cooking\n'
            '• Whether ingredients go to waste due to oversized packages\n',
            textAlign: TextAlign.left,
            style: TextStyle(color: Colors.white70, fontSize: 18, height: 1.5),
          ),
        ),
      ),
    );
  }
}
