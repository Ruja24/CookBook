import 'package:flutter/material.dart';
import '../data/cart.dart';
import '../data/products.dart';
import 'dropdown.dart';

class ShopCategories extends StatelessWidget {
  const ShopCategories({super.key});

  void _addToCart(BuildContext context, String name, double price) {
    Cart.addItem(CartItem(name: name, price: price));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added $name (€${price.toStringAsFixed(2)})'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _addWeightedToCart(
    BuildContext context,
    String name,
    double pricePerKg,
  ) {
    final controller = TextEditingController();
    double computedPrice = 0.0;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setLocalState) {
            return AlertDialog(
              title: Text(name),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('€${pricePerKg.toStringAsFixed(2)} / kg'),
                  const SizedBox(height: 12),

                  TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Enter grams (e.g. 129)',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (text) {
                      final grams = int.tryParse(text) ?? 0;
                      final price = pricePerKg * (grams / 1000.0);

                      setLocalState(() {
                        computedPrice = price;
                      });
                    },
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Price: €${computedPrice.toStringAsFixed(2)}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final grams = int.tryParse(controller.text);

                    if (grams == null || grams <= 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter a valid grams amount.'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                      return;
                    }

                    final finalPrice = pricePerKg * (grams / 1000.0);

                    Cart.addItem(
                      CartItem(name: name, price: finalPrice, grams: grams),
                    );

                    Navigator.pop(context);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Added $name ($grams g) — €${finalPrice.toStringAsFixed(2)}',
                        ),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                  child: const Text('Add'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CategoryDropdown(
          title: 'Vegetables',
          hint: 'Select a vegetable',
          items: ShopProducts.vegetables,
          onPick: (name, price) => _addToCart(context, name, price),
        ),
        const SizedBox(height: 18),

        CategoryDropdown(
          title: 'Fruits',
          hint: 'Select a fruit',
          items: ShopProducts.fruits,
          onPick: (name, price) => _addToCart(context, name, price),
        ),
        const SizedBox(height: 18),

        CategoryDropdown(
          title: 'Frozen Products',
          hint: 'Select a frozen product',
          items: ShopProducts.frozenProducts,
          onPick: (name, price) => _addToCart(context, name, price),
        ),
        const SizedBox(height: 18),

        CategoryDropdown(
          title: 'Dairy Products',
          hint: 'Select a dairy product',
          items: ShopProducts.dairyProducts,
          onPick: (name, price) => _addToCart(context, name, price),
        ),
        const SizedBox(height: 18),

        CategoryDropdown(
          title: 'Meat Products',
          hint: 'Select a meat product',
          items: ShopProducts.meat,
          onPick: (name, price) => _addToCart(context, name, price),
        ),
        const SizedBox(height: 18),

        CategoryDropdown(
          title: 'Bakery Products',
          hint: 'Select a bakery product',
          items: ShopProducts.bakery,
          onPick: (name, price) => _addToCart(context, name, price),
        ),
        const SizedBox(height: 18),

        CategoryDropdown(
          title: 'Sweet Products',
          hint: 'Select a sweet product',
          items: ShopProducts.sweets,
          onPick: (name, price) => _addToCart(context, name, price),
        ),
        CategoryDropdown(
          title: 'Weighted Products per kg',
          hint: 'Select a product',
          items: ShopProducts.weightedProducts,
          onPick: (name, price) => _addWeightedToCart(context, name, price),
        ),
      ],
    );
  }
}
