import 'package:flutter/material.dart';

class CategoryDropdown extends StatelessWidget {
  final String title;
  final String hint;
  final Map<String, double> items;
  final void Function(String name, double price) onPick;

  const CategoryDropdown({
    super.key,
    required this.title,
    required this.hint,
    required this.items,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.15),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white24),
          ),

          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: null,
              isExpanded: true,
              dropdownColor: const Color.fromARGB(255, 133, 41, 38),
              iconEnabledColor: Colors.white70,
              hint: Text(hint, style: const TextStyle(color: Colors.white60)),
              items: items.entries.map((entry) {
                return DropdownMenuItem<String>(
                  value: entry.key,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Product name (left)
                      Text(
                        entry.key,
                        style: const TextStyle(color: Colors.white70),
                      ),

                      // Product price (right)
                      Text(
                        '€${entry.value.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                );
              }).toList(),

              onChanged: (value) {
                if (value == null) return;

                final price = items[value]!;

                onPick(value, price);
              },
            ),
          ),
        ),
      ],
    );
  }
}
