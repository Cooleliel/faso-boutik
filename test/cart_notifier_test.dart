import 'package:faso_boutik/features/cart/domain/cart_state.dart';
import 'package:faso_boutik/features/cart/presentation/providers/cart_providers.dart';
import 'package:faso_boutik/features/catalog/domain/product.dart';
import 'package:faso_boutik/shared/enums/product_category_enum.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const Product pagne = Product(
    id: 'p',
    name: 'Pagne',
    category: ProductCategory.textile,
    price: 15000,
    description: 'x',
    emoji: 'x',
  );

  const Product savon = Product(
    id: 's',
    name: 'Savon',
    category: ProductCategory.cosmetique,
    price: 1500,
    description: 'x',
    emoji: 'x',
  );

  test('Ajouter deux fois le meme produit incrémente la quantité', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);

    container.read(cartProvider.notifier)
      ..add(pagne)
      ..add(pagne)
      ..add(savon);

    final CartState cart = container.read(cartProvider);
    expect(cart.items, hasLength(2));
    expect(cart.totalItems, 3);
    expect(cart.totalPrice, 31500);
    expect(cart.displayTotal, '31 500 FCFA');
  });

  test('Décrémenter à zéro supprime la ligne', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);

    container.read(cartProvider.notifier).add(savon);
    container.read(cartProvider.notifier).decrement('s');

    expect(container.read(cartProvider).isEmpty, true);
  });
}
