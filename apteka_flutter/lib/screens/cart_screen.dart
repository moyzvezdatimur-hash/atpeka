import 'package:flutter/material.dart';
import '../data/products.dart';
import '../models/product.dart';
import '../state/shop_state.dart';

class CartScreen extends StatelessWidget {
  final VoidCallback onBack;

  const CartScreen({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final state = ShopStateScope.of(context);
    final cartProducts = products.where((item) => state.cart.containsKey(item.id)).toList();
    final total = state.cartPrice(cartProducts);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: onBack, icon: const Icon(Icons.arrow_back)),
        title: const Text('Корзина'),
      ),
      body: cartProducts.isEmpty
          ? const Center(child: Text('Корзина пока пустая'))
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 850),
                child: Column(
                  children: [
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: cartProducts.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (_, index) => _cartItem(context, state, cartProducts[index]),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(20),
                      color: Colors.white,
                      child: SafeArea(
                        top: false,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                const Expanded(child: Text('Итого', style: TextStyle(fontSize: 18))),
                                Text('$total ₽', style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
                              ],
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: FilledButton(
                                onPressed: () => _showOrder(context),
                                child: const Padding(
                                  padding: EdgeInsets.all(14),
                                  child: Text('Оформить заказ'),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _cartItem(BuildContext context, ShopState state, Product product) {
    final count = state.cart[product.id] ?? 0;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Container(
            width: 65, height: 65,
            decoration: const BoxDecoration(color: Color(0xFFF2F4F6), shape: BoxShape.circle),
            child: product.imageAsset != null
                ? Padding(
                    padding: const EdgeInsets.all(5),
                    child: Image.asset(product.imageAsset!, fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => Center(
                        child: Text(product.symbol, style: const TextStyle(fontSize: 30)),
                      )),
                  )
                : Center(child: Text(product.symbol, style: const TextStyle(fontSize: 30))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text('${product.price} ₽', style: const TextStyle(color: Colors.grey)),
            ]),
          ),
          IconButton(onPressed: () => state.removeOne(product), icon: const Icon(Icons.remove_circle_outline)),
          Text('$count', style: const TextStyle(fontWeight: FontWeight.bold)),
          IconButton(onPressed: () => state.add(product), icon: const Icon(Icons.add_circle_outline)),
          IconButton(onPressed: () => state.delete(product), icon: const Icon(Icons.delete_outline, color: Colors.red)),
        ],
      ),
    );
  }

  void _showOrder(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Заказ оформлен'),
        content: const Text('Спасибо! Ваш заказ принят. Это демонстрационная версия магазина.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Понятно')),
        ],
      ),
    );
  }
}
