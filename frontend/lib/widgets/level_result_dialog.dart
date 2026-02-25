import 'package:flutter/material.dart';
import '../game/scoring.dart';

class LevelResultDialog extends StatelessWidget {
  final String title;
  final ScoreResult result;
  final String buttonText;
  final VoidCallback onPressed;

  const LevelResultDialog({
    super.key,
    required this.title,
    required this.result,
    required this.buttonText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final starsText = result.stars > 0 ? ('⭐' * result.stars) : '';

    return AlertDialog(
      title: Text(title),
      content: Text(
        '${result.message}\n\n'
        'Spent: €${result.spent.toStringAsFixed(2)}\n'
        '${result.success ? 'Stars: $starsText' : ''}',
      ),
      actions: [TextButton(onPressed: onPressed, child: Text(buttonText))],
    );
  }
}
