import 'package:faso_boutik/shared/enums/product_category_enum.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.description,
    required this.emoji,
  });

  final String id;
  final String name;
  final ProductCategory category;

  final int price;
  final String description;
  final String emoji;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: _readString(json, 'id'),
      name: _readString(json, 'name'),
      category: ProductCategory.fromId(_readString(json, 'category')),
      price: _readInt(json, 'price'),
      description: _readString(json, 'description'),
      emoji: _readString(json, 'emoji'),
    );
  }

  String get imagePath => 'assets/images/products/$id.jpg';

  static String _readString(Map<String, dynamic> json, String key) {
    final Object? value = json[key];
    if (value is! String || value.isEmpty) {
      throw FormatException(
        'La valeur de la clé "$key" est invalide ou manquante.',
      );
    }
    return value;
  }

  static int _readInt(Map<String, dynamic> json, String key) {
    final Object? value = json[key];
    if (value is! int || value <= 0) {
      throw FormatException(
        'La valeur de la clé "$key" est invalide ou manquante.',
      );
    }
    return value;
  }

  String get displayPrice {
    final String digits = price.toString();
    final StringBuffer buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        buffer.write(' ');
      }
      buffer.write(digits[i]);
    }
    return '$buffer FCFA';
  }
}
