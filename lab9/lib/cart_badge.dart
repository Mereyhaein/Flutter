
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/cart.dart';

class CartBadge extends StatelessWidget {
  const CartBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.select<Cart, int>(
      (cart) => cart.count,
    );

    final total = context.select<Cart, int>(
      (cart) => cart.total,
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$total ₸',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 8),
        Badge(
          label: Text('$count'),
          child: IconButton(
            icon: const Icon(Icons.shopping_cart),
            tooltip: 'Open cart',
            onPressed: () {
              Navigator.of(context).pushNamed('/cart');
            },
          ),
        ),
        const SizedBox(width: 12),
      ],
    );
  }
}
