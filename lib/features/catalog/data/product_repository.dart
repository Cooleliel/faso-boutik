import 'dart:convert';

import 'package:faso_boutik/features/catalog/domain/product.dart';
import 'package:flutter/services.dart';

class ProductRepository {
  ProductRepository({
    AssetBundle? bundle,
    this.delay = const Duration(milliseconds: 800),
  }) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;
  final Duration delay;

  static const String assetPath = 'assets/data/products.json';

  List<Product>? _cache;

  Future<List<Product>> loadAll() async {
    final List<Product>? cached = _cache;
    if (cached != null) {
      return cached;
    }
    await Future<void>.delayed(delay);

    final String raw = await _bundle.loadString(assetPath);
    final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
    final List<Product> products = decoded
        .map((entry) => Product.fromJson(entry as Map<String, dynamic>))
        .toList();
    _cache = products;
    return products;
  }

  Future<Product?> loadById(String id) async {
    final List<Product> products = await loadAll();
    for (final Product product in products) {
      if (product.id == id) {
        return product;
      }
    }
    return null;
  }
}
