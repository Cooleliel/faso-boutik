import 'package:faso_boutik/features/cart/presentation/providers/cart_providers.dart';
import 'package:faso_boutik/features/catalog/domain/product.dart';
import 'package:faso_boutik/features/catalog/presentation/providers/product_providers.dart';
import 'package:faso_boutik/features/favorites/presentation/widgets/favorite_button.dart';
import 'package:faso_boutik/shared/widgets/product_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductDetailScreen extends ConsumerWidget {
  const ProductDetailScreen({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<Product?> productAsync = ref.watch(
      productProvider(productId),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(productAsync.value?.name ?? 'Détail'),
        actions: <Widget>[FavoriteButton(productId: productId)],
      ),
      body: productAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (Object error, StackTrace stackTrace) =>
            const Center(child: Text('Impossible de charger le produit')),
        data: (Product? product) {
          if (product == null) {
            return const Center(
              child: Text('Produit introuvable dans le catalogue'),
            );
          }
          return _ProductDetailBody(product: product);
        },
      ),
    );
  }
}

class _ProductDetailBody extends ConsumerWidget {
  const _ProductDetailBody({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final TextTheme text = Theme.of(context).textTheme;
    final ColorScheme colors = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Hero(
            tag: 'product-${product.id}',
            child: ProductImage(
              product: product,
              size: double.infinity,
              height: 260,
              borderRadius: 0,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        product.name,
                        style: text.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Chip(
                      label: Text(product.category.label),
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  product.displayPrice,
                  style: text.titleLarge?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),
                Text(product.description, style: text.bodyMedium),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      ref.read(cartProvider.notifier).add(product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${product.name} ajouté au panier'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                    label: const Text('Ajouter au panier'),
                    icon: const Icon(Icons.add_shopping_cart),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
