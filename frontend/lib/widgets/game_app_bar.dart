import 'package:flutter/material.dart';

class GameAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showExit;
  final VoidCallback? onExit;

  const GameAppBar({
    super.key,
    required this.title,
    this.showExit = true,
    this.onExit,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      centerTitle: true,
      backgroundColor: const Color.fromARGB(255, 165, 80, 65),
      foregroundColor: Colors.black,
      elevation: 0,

      // Right-side buttons
      actions: [
        if (showExit)
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            tooltip: 'Exit to Home',
            onPressed: onExit,
          ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
