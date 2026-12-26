import 'package:flutter/material.dart';
import '../models/product.dart';
import '../state/shop_state.dart';
import '../screens/product_screen.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final state = ShopStateScope.of(context);
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFE9ECEF)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ProductScreen(product: product)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (product.hasDiscount)
                    _tag('Хит', const Color(0xFF7650A5)),
                  const Spacer(),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: () => state.toggleFavorite(product),
                    icon: Icon(
                      state.isFavorite(product) ? Icons.favorite : Icons.favorite_border,
                      color: state.isFavorite(product) ? Colors.red : Colors.grey,
                    ),
                  ),
                ],
              ),
              Center(
                child: Container(
                  width: 112,
                  height: 112,
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: Color(0xFFF4F5F7),
                    shape: BoxShape.circle,
                  ),
                  child: product.imageAsset != null
                      ? Image.asset(product.imageAsset!, fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => Center(
                            child: Text(product.symbol, style: const TextStyle(fontSize: 42)),
                          ))
                      : Center(child: Text(product.symbol, style: const TextStyle(fontSize: 42))),
                ),
              ),
              const SizedBox(height: 12),
              Text(product.name, maxLines: 2, overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
              const SizedBox(height: 4),
              Text(product.subtitle, maxLines: 2, overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.grey, fontSize: 12)),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (product.hasDiscount)
                          Text('${product.oldPrice} ₽',
                            style: const TextStyle(
                              color: Colors.grey,
                              decoration: TextDecoration.lineThrough,
                              fontSize: 11,
                            )),
                        Text('${product.price} ₽',
                          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  FilledButton(
                    onPressed: () => state.add(product),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 13),
                      minimumSize: const Size(42, 38),
                    ),
                    child: const Icon(Icons.add),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
      child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 10)),
    );
  }
}
