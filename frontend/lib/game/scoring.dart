import '../data/cart.dart';
import '../data/levels.dart';

class ScoreResult {
  final bool success;
  final String message;
  final double spent;
  final double remaining;
  final int stars;

  const ScoreResult({
    required this.success,
    required this.message,
    required this.spent,
    required this.remaining,
    required this.stars,
  });
}

class Scoring {
  static ScoreResult evaluate(Level level) {
    final spent = Cart.total;
    final remaining = level.budget - spent;

    final boughtNames = Cart.items.map((e) => e.name).toSet();

    int gramsBoughtFor(String name) {
      return Cart.items
          .where((e) => e.name == name)
          .fold<int>(0, (sum, e) => sum + (e.grams ?? 0));
    }

    final missing = <String>[];

    for (final req in level.requirements) {
      if (req.minGrams != null) {
        final g = gramsBoughtFor(req.productName);
        if (g < req.minGrams!) {
          missing.add('${req.productName} (${req.minGrams}g needed)');
        }
      } else {
        if (!boughtNames.contains(req.productName)) {
          missing.add(req.productName);
        }
      }
    }

    if (missing.isNotEmpty) {
      return ScoreResult(
        success: false,
        message: 'Missing / not enough:\n• ${missing.join('\n• ')}',
        spent: spent,
        remaining: remaining,
        stars: 0,
      );
    }

    if (spent > level.budget) {
      return ScoreResult(
        success: false,
        message:
            'Over budget!\nSpent €${spent.toStringAsFixed(2)} but budget is €${level.budget.toStringAsFixed(2)}.',
        spent: spent,
        remaining: remaining,
        stars: 0,
      );
    }

    final stars = remaining >= 5 ? 3 : (remaining >= 3 ? 2 : 1);

    return ScoreResult(
      success: true,
      message: 'Success!\nRemaining €${remaining.toStringAsFixed(2)}',
      spent: spent,
      remaining: remaining,
      stars: stars,
    );
  }
}
