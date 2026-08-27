import 'package:faso_boutik/features/catalog/domain/product.dart';
import 'package:faso_boutik/features/catalog/presentation/providers/filter_providers.dart';
import 'package:faso_boutik/shared/enums/product_category_enum.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const List<Product> products = <Product>[
    Product(
      id: 'a',
      name: 'Boubou',
      category: ProductCategory.textile,
      price: 25000,
      description: 'x',
      emoji: 'x',
    ),
    Product(
      id: 'x',
      name: 'Savon',
      category: ProductCategory.cosmetique,
      price: 15000,
      description: 'x',
      emoji: 'x',
    ),
    Product(
      id: 'c',
      name: 'Pagne',
      category: ProductCategory.textile,
      price: 15000,
      description: 'x',
      emoji: 'x',
    ),
  ];

  test('La recherche filtre par nom, sans casse', () {
    const CatalogFilters filters = CatalogFilters(query: 'PAG');
    final List<Product> result = filters.apply(products);
    expect(result.map((Product p) => p.id), <String>['c']);
  });

  test('Le filtre de catégorie combine avec le tri par prix décroissant', () {
    const CatalogFilters filters = CatalogFilters(
      category: ProductCategory.textile,
      sort: ProductSort.priceDesc,
    );
    final List<Product> result = filters.apply(products);
    expect(result.map((Product p) => p.id), <String>['a', 'c']);
  });

  test('copyWith(category: () => null) revient bien à << Toutes >>', () {
    const CatalogFilters filters = CatalogFilters(
      category: ProductCategory.livres,
    );
    final CatalogFilters cleared = filters.copyWith(category: () => null);
    expect(cleared.category, isNull);
  });
}
