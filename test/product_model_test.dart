import 'package:flutter_test/flutter_test.dart';
import 'package:faso_boutik/features/catalog/domain/product.dart';
import 'package:faso_boutik/shared/enums/product_category_enum.dart';

void main() {
  test('crée correctement un produit', () {
    const product = Product(
      id: 'test-product',
      name: 'Produit test',
      category: ProductCategory.textile,
      price: 15000,
      description: 'Description test',
      emoji: '🧵',
    );

    expect(product.id, 'test-product');
    expect(product.name, 'Produit test');
    expect(product.price, 15000);
    expect(product.displayPrice, '15 000 FCFA');
  });
}
