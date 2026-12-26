class Product {
  final int id;
  final String name;
  final String subtitle;
  final String category;
  final int price;
  final int? oldPrice;
  final String manufacturer;
  final String description;
  final String ingredients;
  final String recommendation;
  final String form;
  final String expiry;
  final String barcode;
  final String symbol;
  final String? imageAsset;
  final int stock;

  const Product({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.category,
    required this.price,
    this.oldPrice,
    required this.manufacturer,
    required this.description,
    required this.ingredients,
    required this.recommendation,
    required this.form,
    required this.expiry,
    required this.barcode,
    required this.symbol,
    this.imageAsset,
    required this.stock,
  });

  bool get hasDiscount => oldPrice != null && oldPrice! > price;
}
