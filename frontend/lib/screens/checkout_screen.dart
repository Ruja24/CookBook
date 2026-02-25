import 'package:flutter/material.dart';
import '../widgets/game_app_bar.dart';
import '../widgets/game_bottom_nav.dart';
import '../data/cart.dart';
import 'home_screen.dart';
import '../data/levels.dart';
import '../game/scoring.dart';
import '../game/game_session.dart';
import '../widgets/level_result_dialog.dart';
import 'level_screen.dart';
import 'game_finished_screen.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,

      appBar: GameAppBar(
        title: 'Checkout',
        showExit: true,
        onExit: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
            (route) => false,
          );
        },
      ),

      // PAGE DESIGN (BACKGROUND)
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

        //  CONTENT WRAPPER
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //  HEADER TEXT
              const Text(
                'Your cart',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              //  CART BOX (ITEMS LIST)
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Cart.items.isEmpty
                      ? const Center(
                          child: Text(
                            'Cart is empty',
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 18,
                            ),
                          ),
                        )
                      : ListView.separated(
                          itemCount: Cart.items.length,
                          separatorBuilder: (_, __) =>
                              const Divider(color: Colors.white24),

                          itemBuilder: (context, i) {
                            final item = Cart.items[i];
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  item.grams == null
                                      ? item.name
                                      : '${item.name} (${item.grams}g)',
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 16,
                                  ),
                                ),

                                Text(
                                  '€${item.price.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                ),
              ),

              const SizedBox(height: 12),

              //  TOTAL BOX
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white24),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Total',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '€${Cart.total.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              //  ACTION BUTTONS (CLEAR + COOK)
              Row(
                children: [
                  //  CLEAR CART
                  Expanded(
                    flex: 1, // smaller width
                    child: SizedBox(
                      height: 48,
                      child: TextButton(
                        onPressed: () {
                          Cart.clear();

                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const CheckoutScreen(),
                            ),
                          );
                        },
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.black.withOpacity(0.15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: const BorderSide(color: Colors.white24),
                          ),
                        ),
                        child: const Text(
                          'Clear',
                          style: TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // ---------
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 48,
                      child: TextButton(
                        onPressed: () {
                          final level = Levels.current;
                          final result = Scoring.evaluate(level);

                          showDialog(
                            context: context,
                            builder: (_) => LevelResultDialog(
                              title: result.success
                                  ? 'Level Passed!'
                                  : 'Level Failed',
                              result: result,
                              buttonText: result.success
                                  ? 'Continue'
                                  : 'Restart',
                              onPressed: () {
                                Navigator.pop(context);

                                if (!result.success) {
                                  Cart.clear();
                                  Navigator.pop(context);
                                  return;
                                }

                                GameSession.addStars(result.stars);
                                Cart.clear();

                                if (Levels.isLast) {
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          const GameFinishedScreen(),
                                    ),
                                    (route) => false,
                                  );
                                  return;
                                }

                                Levels.advance();
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => LevelScreen(
                                      levelIndex: Levels.currentIndex,
                                    ),
                                  ),
                                  (route) => false,
                                );
                              },
                            ),
                          );
                        },

                        style: TextButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            165,
                            80,
                            65,
                          ), // AppBar color
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: const BorderSide(
                              color: Colors.white24,
                              width: 1.5,
                            ),
                          ),
                        ),
                        child: const Text(
                          'Cook',
                          style: TextStyle(
                            color: Colors.black87,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),

      // Reused bottom navigation bar
      bottomNavigationBar: const GameBottomNav(activeIndex: 2),
    );
  }
}
