import 'package:faso_boutik/features/catalog/data/product_repository.dart';
import 'package:faso_boutik/features/catalog/domain/product.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

//** Fournisseur du dépôt de produits */
final Provider<ProductRepository> productRepositoryProvider =
    Provider<ProductRepository>((Ref ref) {
      return ProductRepository();
    });

//**Récupérer tous les produits */
final FutureProvider<List<Product>> productsProvider =
    FutureProvider<List<Product>>((Ref ref) async {
      final ProductRepository productRepository = ref.watch(
        productRepositoryProvider,
      );
      return productRepository.loadAll();
    });

//**Récupérer un produit par son ID */
final FutureProviderFamily<Product?, String> productProvider =
    FutureProvider.family<Product?, String>((Ref ref, String productId) async {
      final ProductRepository productRepository = ref.watch(
        productRepositoryProvider,
      );
      return productRepository.loadById(productId);
    });
