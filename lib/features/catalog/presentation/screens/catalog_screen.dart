import 'package:faso_boutik/app/router/app_router.dart';
import 'package:faso_boutik/features/cart/presentation/providers/cart_providers.dart';
import 'package:faso_boutik/features/catalog/domain/product.dart';
import 'package:faso_boutik/features/catalog/presentation/providers/filter_providers.dart';
import 'package:faso_boutik/features/catalog/presentation/providers/product_providers.dart';
import 'package:faso_boutik/features/catalog/presentation/widgets/product_card.dart';
import 'package:faso_boutik/features/favorites/presentation/widgets/favorite_button.dart';
import 'package:faso_boutik/shared/enums/product_category_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

//** Écran principal du catalogue de produits */
class CatalogScreen extends ConsumerWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<Product>> products = ref.watch(
      filteredProductsProvider,
    );
    final CatalogFilters filters = ref.watch(filtersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Faso Boutik'),
        actions: <Widget>[
          IconButton(
            tooltip: 'Favoris',
            icon: Icon(Icons.favorite_outline),
            onPressed: () => context.pushNamed(RouteNames.favorites),
          ),
          Consumer(
            builder: (BuildContext context, WidgetRef ref, Widget? _) {
              final int count = ref.watch(cartCountProvider);
              return IconButton(
                onPressed: () => context.pushNamed(RouteNames.cart),
                icon: Badge(
                  isLabelVisible: count > 0,
                  label: Text('$count'),
                  child: const Icon(Icons.shopping_cart_outlined),
                ),
              );
            },
          ),
          PopupMenuButton<ProductSort>(
            tooltip: 'Trier',
            icon: Icon(Icons.sort),
            initialValue: filters.sort,
            onSelected: (ProductSort sort) =>
                ref.read(filtersProvider.notifier).setSort(sort),
            itemBuilder: (BuildContext context) =>
                <PopupMenuEntry<ProductSort>>[
                  for (final ProductSort sort in ProductSort.values)
                    PopupMenuItem<ProductSort>(
                      value: sort,
                      child: Text(sort.label),
                    ),
                ],
          ),
        ],
      ),

      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: SearchBar(
              hintText: 'Rechercher un produit....',
              leading: const Icon(Icons.search),
              elevation: const WidgetStatePropertyAll<double>(1),
              onChanged: (String query) =>
                  ref.read(filtersProvider.notifier).setQuery(query),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: <Widget>[
                  FilterChip(
                    label: const Text('Toutes'),
                    selected: filters.category == null,
                    onSelected: (bool _) =>
                        ref.read(filtersProvider.notifier).setCategory(null),
                  ),
                  for (final ProductCategory category
                      in ProductCategory.values) ...<Widget>[
                    const SizedBox(width: 8),
                    FilterChip(
                      label: Text(category.label),
                      selected: filters.category == category,
                      onSelected: (bool _) => ref
                          .read(filtersProvider.notifier)
                          .setCategory(
                            filters.category == category ? null : category,
                          ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          Expanded(
            child: products.when(
              loading: () => const Center(child: CircularProgressIndicator()),

              error: (Object error, StackTrace stackTrace) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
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
              data: (List<Product> filtered) {
                return filtered.isEmpty
                    ? Center(child: Text('Aucun produit ne correspond'))
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: filtered.length,

                        itemBuilder: (BuildContext context, int index) {
                          return ProductCard(
                            product: filtered[index],
                            trailing: FavoriteButton(
                              productId: filtered[index].id,
                            ),
                            onTap: () => context.pushNamed(
                              RouteNames.product,
                              pathParameters: <String, String>{
                                'id': filtered[index].id,
                              },
                            ),
                          );
                        },
                      );
              },
            ),
          ),
        ],
      ),
    );
  }
}
