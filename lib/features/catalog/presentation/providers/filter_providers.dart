import 'package:faso_boutik/features/catalog/domain/product.dart';
import 'package:faso_boutik/features/catalog/presentation/providers/product_providers.dart';
import 'package:faso_boutik/shared/enums/product_category_enum.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

//** Enumération pour le tri des produits */
enum ProductSort {
  name('Nom A -> Z'),
  priceAsc('Prix croissant'),
  priceDesc('Prix décroissant');

  const ProductSort(this.label);

  final String label;
}

//** Classe pour gérer les filtres du catalogue */
class CatalogFilters {
  const CatalogFilters({
    this.query = '',
    this.category,
    this.sort = ProductSort.name,
  });

  final String query;
  final ProductCategory? category;
  final ProductSort sort;

  CatalogFilters copyWith({
    String? query,
    ProductCategory? Function()? category,
    ProductSort? sort,
  }) {
    return CatalogFilters(
      query: query ?? this.query,
      category: category != null ? category() : this.category,
      sort: sort ?? this.sort,
    );
  }

  //** Appliquer les filtres sur une liste de produits */
  List<Product> apply(List<Product> products) {
    final String normalizedQuery = query.toLowerCase().trim();

    final List<Product> filtered = products.where((Product product) {
      final bool matchesQuery =
          category == null || product.category == category;

      final bool matchesCategory =
          normalizedQuery.isEmpty ||
          product.name.toLowerCase().contains(normalizedQuery);
      return matchesQuery && matchesCategory;
    }).toList();

    //** Appliquer le tri sur la liste filtrée */
    switch (sort) {
      case ProductSort.name:
        filtered.sort((Product a, Product b) => a.name.compareTo(b.name));
      case ProductSort.priceAsc:
        filtered.sort((Product a, Product b) => a.price.compareTo(b.price));
      case ProductSort.priceDesc:
        filtered.sort((Product a, Product b) => b.price.compareTo(a.price));
    }
    return filtered;
  }
}

class FiltersNotifier extends Notifier<CatalogFilters> {
  @override
  CatalogFilters build() {
    return const CatalogFilters();
  }

  void setQuery(String query) {
    state = state.copyWith(query: query);
  }

  void setCategory(ProductCategory? category) {
    state = state.copyWith(category: () => category);
  }

  void setSort(ProductSort sort) {
    state = state.copyWith(sort: sort);
  }
}

final NotifierProvider<FiltersNotifier, CatalogFilters> filtersProvider =
    NotifierProvider<FiltersNotifier, CatalogFilters>(FiltersNotifier.new);

final Provider<AsyncValue<List<Product>>> filteredProductsProvider =
    Provider<AsyncValue<List<Product>>>((Ref ref) {
      final AsyncValue<List<Product>> products = ref.watch(productsProvider);
      final CatalogFilters filters = ref.watch(filtersProvider);

      return products.whenData((List<Product> list) => filters.apply(list));
    });
