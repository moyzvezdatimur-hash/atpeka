import 'package:flutter/material.dart';
import '../data/products.dart';
import '../models/product.dart';
import '../state/shop_state.dart';
import '../widgets/product_card.dart';
import 'cart_screen.dart';
import 'favorites_screen.dart';
import 'product_screen.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  int selectedTab = 0;
  String selectedCategory = 'Все';
  String searchText = '';

  final categories = const ['Все', 'Горло', 'Простуда', 'Уход', 'Перевязка'];

  @override
  Widget build(BuildContext context) {
    final state = ShopStateScope.of(context);
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        if (selectedTab == 1) return FavoritesScreen(onBack: () => setState(() => selectedTab = 0));
        if (selectedTab == 2) return CartScreen(onBack: () => setState(() => selectedTab = 0));
        return _buildHome(context, state);
      },
    );
  }

  Widget _buildHome(BuildContext context, ShopState state) {
    final filtered = products.where((product) {
      final matchesCategory = selectedCategory == 'Все' || product.category == selectedCategory;
      final query = searchText.toLowerCase();
      final matchesSearch = product.name.toLowerCase().contains(query) ||
          product.subtitle.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: const Color(0xFFE2F6F4), borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.local_pharmacy, color: Color(0xFF16A6A0)),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Аптека рядом', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                Text('Здоровье начинается здесь', style: TextStyle(fontSize: 11, color: Colors.grey)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(onPressed: () => setState(() => selectedTab = 1),
            icon: const Icon(Icons.favorite_border)),
          Stack(
            children: [
              IconButton(onPressed: () => setState(() => selectedTab = 2),
                icon: const Icon(Icons.shopping_bag_outlined)),
              if (state.cartCount > 0)
                Positioned(right: 5, top: 5, child: CircleAvatar(
                  radius: 9, backgroundColor: Colors.red,
                  child: Text('${state.cartCount}', style: const TextStyle(fontSize: 10, color: Colors.white)),
                )),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: ListView(
            padding: const EdgeInsets.all(18),
            children: [
              _banner(context),
              const SizedBox(height: 20),
              TextField(
                onChanged: (value) => setState(() => searchText = value),
                decoration: InputDecoration(
                  hintText: 'Найти лекарство или товар',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 22),
              const Text('Категории', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              SizedBox(
                height: 42,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final active = selectedCategory == category;
                    return ChoiceChip(
                      label: Text(category),
                      selected: active,
                      onSelected: (_) => setState(() => selectedCategory = category),
                      selectedColor: const Color(0xFFDDF5F2),
                      labelStyle: TextStyle(color: active ? const Color(0xFF087F79) : Colors.black87),
                    );
                  },
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  const Expanded(child: Text('Популярные товары',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
                  Text('${filtered.length} товаров', style: const TextStyle(color: Colors.grey)),
                ],
              ),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;
                  final columns = width > 950 ? 4 : width > 620 ? 3 : width > 390 ? 2 : 1;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: filtered.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: columns == 1 ? 1.25 : 0.72,
                    ),
                    itemBuilder: (_, index) => ProductCard(product: filtered[index]),
                  );
                },
              ),
              const SizedBox(height: 24),
              _infoStrip(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (index) => setState(() => selectedTab = index),
        destinations: [
          const NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Главная'),
          const NavigationDestination(icon: Icon(Icons.favorite_border), label: 'Избранное'),
          NavigationDestination(
            icon: Badge(label: Text('${state.cartCount}'), isLabelVisible: state.cartCount > 0,
              child: const Icon(Icons.shopping_bag_outlined)),
            label: 'Корзина',
          ),
        ],
      ),
    );
  }

  Widget _banner(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(colors: [Color(0xFF16A6A0), Color(0xFF087E83)]),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Вместе дешевле', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('Подборки и выгодные предложения на каждый день',
                  style: TextStyle(color: Colors.white, height: 1.4)),
                const SizedBox(height: 14),
                OutlinedButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(
                    builder: (_) => ProductScreen(product: products[0]))),
                  style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white)),
                  child: const Text('Смотреть товары'),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.medication, size: 78, color: Colors.white70),
        ],
      ),
    );
  }

  Widget _infoStrip() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
      child: const Wrap(
        alignment: WrapAlignment.spaceAround,
        spacing: 20,
        runSpacing: 14,
        children: [
          _InfoItem(icon: Icons.local_shipping_outlined, title: 'Быстрая доставка', subtitle: 'По городу'),
          _InfoItem(icon: Icons.verified_user_outlined, title: 'Качество товаров', subtitle: 'Проверенные поставки'),
          _InfoItem(icon: Icons.support_agent, title: 'Поддержка', subtitle: 'Всегда на связи'),
        ],
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _InfoItem({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, color: const Color(0xFF16A6A0), size: 28),
      const SizedBox(width: 8),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 11)),
      ]),
    ]);
  }
}
