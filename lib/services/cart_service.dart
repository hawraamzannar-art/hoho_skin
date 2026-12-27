import 'package:flutter/foundation.dart';
import 'package:hoho_skin/models/product_model.dart';

class CartService extends ChangeNotifier {
  CartService._();
  static final instance = CartService._();

  final Map<Product, int> _items = {};
  Map<Product, int> get items => Map.unmodifiable(_items);
  int get count => _items.values.fold(0, (a, b) => a + b);
  double get subtotal => _items.entries.fold(0, (sum, e) => sum + e.key.price * e.value);
  double get delivery => _items.isEmpty || subtotal >= 100 ? 0 : 6;
  double get total => subtotal + delivery;

  void add(Product product, [int quantity = 1]) {
    _items[product] = (_items[product] ?? 0) + quantity;
    notifyListeners();
  }

  void setQuantity(Product product, int quantity) {
    if (quantity <= 0) {
      _items.remove(product);
    } else {
      _items[product] = quantity;
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
