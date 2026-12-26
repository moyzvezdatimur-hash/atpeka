import 'package:flutter/material.dart';
import '../data/products.dart';
import '../state/shop_state.dart';
import '../widgets/product_card.dart';

class FavoritesScreen extends StatelessWidget {
  final VoidCallback onBack;

  const FavoritesScreen({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final state = ShopStateScope.of(context);
    final favoriteProducts = products.where((item) => state.favorites.contains(item.id)).toList();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: onBack, icon: const Icon(Icons.arrow_back)),
        title: const Text('Избранное'),
      ),
      body: favoriteProducts.isEmpty
          ? const Center(child: Text('Пока нет избранных товаров'))
          : Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                itemCount: favoriteProducts.length,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 260, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 0.72,
                ),
                itemBuilder: (_, index) => ProductCard(product: favoriteProducts[index]),
              ),
            ),
    );
  }
}
