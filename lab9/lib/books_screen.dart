
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'cart_badge.dart';
import 'models/book.dart';
import 'models/cart.dart';

class BooksScreen extends StatefulWidget {
  const BooksScreen({super.key});

  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {
  String search = '';

  @override
  Widget build(BuildContext context) {
    debugPrint('BooksScreen build');

    final filteredBooks = books.where((book) {
      final query = search.toLowerCase();

      return book.title.toLowerCase().contains(query) ||
          book.author.toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Books'),
        actions: const [CartBadge()],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search books',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  search = value;
                });
              },
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                for (final book in filteredBooks)
                  _BookRow(book: book),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BookRow extends StatelessWidget {
  const _BookRow({required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    debugPrint('row ${book.title}');

    final quantity = context.select<Cart, int>(
      (cart) => cart.quantityOf(book),
    );

    return ListTile(
      leading: const Icon(
        Icons.menu_book,
        color: Colors.orange,
      ),
      title: Text(book.title),
      subtitle: Text(
        '${book.author}\n${book.price} ₸',
      ),
      isThreeLine: true,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (quantity > 0)
            Text('×$quantity'),
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            tooltip: 'Add book',
            onPressed: () {
              context.read<Cart>().add(book);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${book.title} added to cart'),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}