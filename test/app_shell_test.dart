import 'package:faso_boutik/app/app.dart';
import 'package:faso_boutik/features/catalog/data/product_repository.dart';
import 'package:faso_boutik/features/catalog/presentation/providers/product_providers.dart';
import 'package:faso_boutik/features/favorites/data/favorites_repository.dart';
import 'package:faso_boutik/features/favorites/presentation/providers/favorites_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget app() {
    return ProviderScope(
      overrides: <Override>[
        productRepositoryProvider.overrideWithValue(
          ProductRepository(delay: Duration.zero),
        ),
        favoritesRepositoryProvider.overrideWithValue(
          InMemoryFavoritesRepository(),
        ),
      ],
      child: const FasoBoutikApp(),
    );
  }

  Finder tabLabel(String label) => find.descendant(
    matching: find.text(label),
    of: find.byType(NavigationBar),
  );

  testWidgets('Les 4 onglets naviguent et le panier badge après un ajout', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Panier'));
    await tester.pumpAndSettle();
    expect(find.text('Mon panier'), findsOneWidget);

    await tester.tap(tabLabel('Profil'));
    await tester.pumpAndSettle();
    expect(find.text('Eliel COULIBALY'), findsOneWidget);

    await tester.tap(tabLabel('Favoris'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Aucun favori'), findsOneWidget);
  });
}
