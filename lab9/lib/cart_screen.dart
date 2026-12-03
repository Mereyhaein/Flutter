
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/book.dart';
import 'models/cart.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  Future<void>  (BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Clear cart?'),
        content: const Text(
          'Do you want to remove all books?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext, false);
            },
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext, true);
            },
            child: const Text('Clear'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      context.read<Cart>().clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('CartScreen build');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: 'Clear cart',
            onPressed: () => _confirmClear(context),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Consumer<Cart>(
              builder: (context, cart, child) {
                final items = cart.items;

                if (items.isEmpty) {
                  return const Center(
                    child: Text('Your cart is empty'),
                  );
                }

                return ListView(
                  children: [
                    for (final entry in items.entries)
                      _CartRow(
                        book: entry.key,
                        quantity: entry.value,
                      ),
                  ],
                );
              },
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Consumer<Cart>(
              builder: (context, cart, child) {
                return Text(
                  'Total: ${cart.total} ₸',
                  style: Theme.of(context).textTheme.titleLarge,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CartRow extends StatelessWidget {
  const _CartRow({
    required this.book,
    required this.quantity,
  });

  final Book book;
  final int quantity;

  @override
  Widget build(BuildContext context) {
    debugPrint('cart row ${book.title}');

    return ListTile(
      leading: const Icon(Icons.book),
      title: Text(book.title),
      subtitle: Text(
        '${book.price} ₸ × $quantity = ${book.price * quantity} ₸',
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.remove),
            onPressed: () {
              context.read<Cart>().decrease(book);
            },
          ),
          Text('$quantity'),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              context.read<Cart>().add(book);
            },
          ),
          IconButton(
            icon: const Icon(Icons.close),
            tooltip: 'Remove book',
            onPressed: () {
              context.read<Cart>().remove(book);
            },
          ),
        ],
      ),
    );
  }
}
