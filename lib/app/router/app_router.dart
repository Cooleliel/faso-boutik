import 'package:faso_boutik/app/widgets/app_shell.dart';
import 'package:faso_boutik/features/cart/presentation/screens/cart_screen.dart';
import 'package:faso_boutik/features/catalog/presentation/screens/catalog_screen.dart';
import 'package:faso_boutik/features/catalog/presentation/screens/product_detail_screen.dart';
import 'package:faso_boutik/features/favorites/presentation/screens/favorites_screen.dart';
import 'package:faso_boutik/features/profile/presentation/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

abstract class RouteNames {
  static const String catalog = 'catalogue';
  static const String product = 'produit';
  static const String favorites = 'favoris';
  static const String cart = 'panier';
  static const String profile = 'profil';
}

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

final Provider<GoRouter> appRouterProvider = Provider<GoRouter>((Ref ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    routes: <RouteBase>[
      StatefulShellRoute.indexedStack(
        builder:
            (
              BuildContext context,
              GoRouterState state,
              StatefulNavigationShell navigationShell,
            ) => AppShell(navigationShell: navigationShell),
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/',
                name: RouteNames.catalog,
                builder: (BuildContext context, GoRouterState state) =>
                    const CatalogScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/favorites',
                name: RouteNames.favorites,
                builder: (BuildContext context, GoRouterState state) =>
                    const FavoritesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/cart',
                name: RouteNames.cart,
                builder: (BuildContext context, GoRouterState state) =>
                    const CartScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/profile',
                name: RouteNames.profile,
                builder: (BuildContext context, GoRouterState state) =>
                    const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/product/:id',
        name: RouteNames.product,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (BuildContext context, GoRouterState state) =>
            ProductDetailScreen(productId: state.pathParameters['id']!),
      ),
    ],
  );
});
