import 'package:faso_boutik/features/cart/presentation/screens/cart_screen.dart';
import 'package:faso_boutik/features/catalog/presentation/screens/catalog_screen.dart';
import 'package:faso_boutik/features/catalog/presentation/screens/product_detail_screen.dart';
import 'package:faso_boutik/features/favorites/presentation/screens/favorites_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

abstract class RouteNames {
  static const String catalog = 'catalogue';
  static const String product = 'produit';
  static const String cart = 'panier';
  static const String favorites = 'favoris';
}

final Provider<GoRouter> appRouterProvider = Provider<GoRouter>((Ref ref) {
  return GoRouter(
    initialLocation: '/',
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        name: RouteNames.catalog,
        builder: (BuildContext context, GoRouterState state) => CatalogScreen(),
      ),
      GoRoute(
        path: '/product/:id',
        name: RouteNames.product,
        builder: (BuildContext context, GoRouterState state) =>
            ProductDetailScreen(productId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/cart',
        name: RouteNames.cart,
        builder: (BuildContext context, GoRouterState state) => CartScreen(),
      ),
      GoRoute(
        path: '/favorites',
        name: RouteNames.favorites,
        builder: (BuildContext context, GoRouterState state) =>
            const FavoritesScreen(),
      ),
    ],
  );
});
