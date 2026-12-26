import 'package:flutter/material.dart';
import '../models/product.dart';

class ShopState extends ChangeNotifier {
  final Map<int, int> _cart = {};
  final Set<int> _favorites = {};

  Map<int, int> get cart => Map.unmodifiable(_cart);
  Set<int> get favorites => Set.unmodifiable(_favorites);

  int get cartCount => _cart.values.fold(0, (sum, count) => sum + count);

  int cartPrice(Iterable<Product> products) {
    var total = 0;
    for (final product in products) {
      total += product.price * (_cart[product.id] ?? 0);
    }
    return total;
  }

  void add(Product product) {
    _cart[product.id] = (_cart[product.id] ?? 0) + 1;
    notifyListeners();
  }

  void removeOne(Product product) {
    final count = _cart[product.id] ?? 0;
    if (count <= 1) {
      _cart.remove(product.id);
    } else {
      _cart[product.id] = count - 1;
    }
    notifyListeners();
  }

  void delete(Product product) {
    _cart.remove(product.id);
    notifyListeners();
  }

  void toggleFavorite(Product product) {
    if (_favorites.contains(product.id)) {
      _favorites.remove(product.id);
    } else {
      _favorites.add(product.id);
    }
    notifyListeners();
  }

  bool isFavorite(Product product) => _favorites.contains(product.id);
}

class ShopStateScope extends InheritedNotifier<ShopState> {
  const ShopStateScope({
    super.key,
    required ShopState state,
    required super.child,
  }) : super(notifier: state);

  static ShopState of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<ShopStateScope>()!.notifier!;
  }
}
