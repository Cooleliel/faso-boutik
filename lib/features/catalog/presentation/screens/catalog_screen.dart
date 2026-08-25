import 'package:faso_boutik/features/catalog/domain/product.dart';
import 'package:faso_boutik/features/catalog/presentation/providers/product_provider.dart';
import 'package:faso_boutik/features/catalog/presentation/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

//** Écran principal du catalogue de produits */
class CatalogScreen extends ConsumerWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<Product>> products = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Faso Boutik')),

      body: products.when(
        loading: () => const Center(child: CircularProgressIndicator()),

        error: (Object error, StackTrace stackTrace) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64),
              const SizedBox(height: 16),

              Text('Impossible de charger le catalogue de produits.'),
              const SizedBox(height: 16),

              FilledButton.icon(
                onPressed: () => ref.invalidate(productsProvider),

                icon: const Icon(Icons.refresh),
                label: const Text('Réessayer'),
              ),
            ],
          ),
        ),
        data: (List<Product> products) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: products.length,

            itemBuilder: (BuildContext context, int index) {
              return ProductCard(product: products[index], onTap: () {});
            },
          );
        },
      ),
    );
  }
}
