import 'package:flutter/material.dart';
import '../models/product.dart';
import '../data/products.dart';
import '../state/shop_state.dart';
import '../widgets/product_card.dart';

class ProductScreen extends StatelessWidget {
  final Product product;

  const ProductScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final state = ShopStateScope.of(context);
    final similar = products.where((item) => item.id != product.id && item.category == product.category).take(4).toList();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
        title: const Text('Карточка товара'),
        actions: [
          IconButton(
            onPressed: () => state.toggleFavorite(product),
            icon: Icon(state.isFavorite(product) ? Icons.favorite : Icons.favorite_border,
              color: state.isFavorite(product) ? Colors.red : null),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: ListView(
            padding: const EdgeInsets.all(18),
            children: [
              Container(
                height: 250,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
                child: Center(
                  child: Container(
                    width: 210,
                    height: 210,
                    padding: const EdgeInsets.all(14),
                    decoration: const BoxDecoration(color: Color(0xFFF4F5F7), shape: BoxShape.circle),
                    child: product.imageAsset != null
                        ? Image.asset(product.imageAsset!, fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) => Center(
                              child: Text(product.symbol, style: const TextStyle(fontSize: 82)),
                            ))
                        : Center(child: Text(product.symbol, style: const TextStyle(fontSize: 82))),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text('Внешний вид товара может отличаться от изображения',
                style: TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(height: 18),
              Text(product.name, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Text(product.subtitle, style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 12),
              Text('В наличии: ${product.stock} шт.', style: const TextStyle(color: Colors.grey)),
              const Divider(height: 28),
              Row(
                children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      if (product.hasDiscount)
                        Text('${product.oldPrice} ₽', style: const TextStyle(
                          color: Colors.grey, decoration: TextDecoration.lineThrough)),
                      Text('${product.price} ₽', style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
                    ]),
                  ),
                  FilledButton.icon(
                    onPressed: () {
                      state.add(product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Товар добавлен в корзину')),
                      );
                    },
                    icon: const Icon(Icons.add_shopping_cart),
                    label: const Text('В корзину'),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _detail('Производитель', product.manufacturer),
              _detail('Состав', product.ingredients),
              _detail('Рекомендации к применению', product.recommendation),
              _detail('Описание', product.description),
              _detail('Специальные указания', 'Перед применением ознакомьтесь с инструкцией. При необходимости обратитесь к специалисту.'),
              _detail('Форма выпуска', product.form),
              _detail('Срок годности', product.expiry),
              _detail('Штрих-код и вес', product.barcode),
              if (similar.isNotEmpty) ...[
                const SizedBox(height: 22),
                const Text('Похожие товары', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                SizedBox(
                  height: 310,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: similar.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (_, index) => SizedBox(width: 205, child: ProductCard(product: similar[index])),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _detail(String title, String value) {
    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 8),
      child: ExpansionTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [Align(alignment: Alignment.centerLeft, child: Text(value))],
      ),
    );
  }
}
