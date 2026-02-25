class GameSession {
  static int totalStars = 0;

  static void reset() {
    totalStars = 0;
  }

  static void addStars(int stars) {
    totalStars += stars;
  }
}
