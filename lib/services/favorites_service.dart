import 'package:flutter/foundation.dart';
import 'package:hoho_skin/models/product_model.dart';

class FavoritesService extends ChangeNotifier {
  FavoritesService._();
  static final instance = FavoritesService._();

  final Set<Product> _items = {};
  List<Product> get items => _items.toList();
  bool contains(Product product) => _items.contains(product);

  void toggle(Product product) {
    if (!_items.remove(product)) {
      _items.add(product);
    }
    notifyListeners();
  }
}
