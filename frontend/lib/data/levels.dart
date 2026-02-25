class LevelRequirement {
  final String productName;

  final int? minGrams;

  const LevelRequirement({required this.productName, this.minGrams});
}

class Level {
  final int number;
  final String title;
  final double budget;
  final List<LevelRequirement> requirements;

  const Level({
    required this.number,
    required this.title,
    required this.budget,
    required this.requirements,
  });
}

class Levels {
  static final List<Level> all = [
    const Level(
      number: 1,
      title: 'Bolognaise',
      budget: 12.0,
      requirements: [
        LevelRequirement(productName: 'Minced meat', minGrams: 300),
        LevelRequirement(productName: 'Pasta 500g pack'),
        LevelRequirement(productName: 'Garlic 1 bulb'),
        LevelRequirement(productName: 'Onion 1pc'),
      ],
    ),

    const Level(
      number: 2,
      title: 'Burger',
      budget: 10.0,
      requirements: [
        LevelRequirement(productName: 'Burger buns 4 pack'),
        LevelRequirement(productName: 'Cheese slices 200g pack (10 slices)'),
        LevelRequirement(productName: 'Tomato'),
        LevelRequirement(productName: 'Romaine lettuce 1 head'),
        LevelRequirement(productName: 'Burger patty 2pc'),
      ],
    ),

    const Level(
      number: 3,
      title: 'Pizza',
      budget: 11.0,
      requirements: [
        LevelRequirement(productName: 'Pizza dough 1pc'),
        LevelRequirement(productName: 'Mozrella 125g pack'),
        LevelRequirement(productName: 'Ham 200g'),
        LevelRequirement(productName: 'Onion 1pc'),
      ],
    ),
  ];

  static int currentIndex = 0;

  static Level get current => all[currentIndex];

  static bool get isLast => currentIndex >= all.length - 1;

  static void reset() {
    currentIndex = 0;
  }

  static void advance() {
    if (!isLast) currentIndex++;
  }
}
