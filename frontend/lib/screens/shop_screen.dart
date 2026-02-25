import 'package:flutter/material.dart';
import '../widgets/game_app_bar.dart';
import '../widgets/game_bottom_nav.dart';
import '../widgets/shop_categories.dart';
import 'home_screen.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,

      appBar: GameAppBar(
        title: 'Shop',
        showExit: true,
        onExit: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
            (route) => false,
          );
        },
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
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

            // Scrollable so all dropdowns move together
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: h),
                child: const Padding(
                  padding: EdgeInsets.all(16),

                  // One line: all dropdown sections live inside ShopCategories
                  child: ShopCategories(),
                ),
              ),
            ),
          );
        },
      ),

      bottomNavigationBar: const GameBottomNav(activeIndex: 0),
    );
  }
}
