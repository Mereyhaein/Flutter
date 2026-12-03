
import 'package:flutter/foundation.dart';

import 'book.dart';

class Cart extends ChangeNotifier {
  final Map<Book, int> _qty = {};

  Map<Book, int> get items => Map.unmodifiable(_qty);

  int get count =>
      _qty.values.fold(0, (sum, quantity) => sum + quantity);

  int get total => _qty.entries.fold(
        0,
        (sum, entry) => sum + entry.key.price * entry.value,
      );

  int quantityOf(Book book) => _qty[book] ?? 0;

  bool add(Book book) {
    _qty[book] = quantityOf(book) + 1;
    notifyListeners();
    return true;
  }

  void remove(Book book) {
    if (_qty.remove(book) != null) {
      notifyListeners();
    }
  }

  void decrease(Book book) {
    final quantity = quantityOf(book);

    if (quantity == 0) return;

    if (quantity == 1) {
      _qty.remove(book);
    } else {
      _qty[book] = quantity - 1;
    }

    notifyListeners();
  }

  void clear() {
    if (_qty.isEmpty) return;

    _qty.clear();
    notifyListeners();
  }
}
