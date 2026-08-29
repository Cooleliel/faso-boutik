import 'package:faso_boutik/app/router/app_router.dart';
import 'package:faso_boutik/features/catalog/domain/product.dart';
import 'package:faso_boutik/features/catalog/presentation/providers/product_providers.dart';
import 'package:faso_boutik/features/catalog/presentation/widgets/product_card.dart';
import 'package:faso_boutik/features/favorites/presentation/providers/favorites_providers.dart';
import 'package:faso_boutik/features/favorites/presentation/widgets/favorite_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<Product>> productsAsync = ref.watch(productsProvider);
    final Set<String> favoriteIds = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Mes favoris')),
      body: productsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (Object error, StackTrace stackTrace) =>
            const Center(child: Text('Impossible de charger le catalogue')),
        data: (List<Product> products) {
          final List<Product> favorites = products
              .where((Product product) => favoriteIds.contains(product.id))
              .toList();

          if (favorites.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Text(
                  'Aucun favori pour le moment.\n'
                  'Touche le cœur d\'un produit pour le retrouver ici.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: favorites.length,
            itemBuilder: (BuildContext context, int index) {
              final Product product = favorites[index];
              return ProductCard(
                product: product,
                trailing: FavoriteButton(productId: product.id),
                onTap: () => context.pushNamed(
                  RouteNames.product,
                  pathParameters: <String, String>{'id': product.id},
                ),
              );
            },
          );
        },
      ),
    );
  }
}
