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
  Widget appWithOverrides({required ProductRepository repository}) {
    return ProviderScope(
      overrides: <Override>[
        productRepositoryProvider.overrideWithValue(repository),
        // Les tests ne passent pas par main() : on fournit l'implémentation
        // mémoire — exactement le rôle pour lequel elle a été écrite.
        favoritesRepositoryProvider.overrideWithValue(
          InMemoryFavoritesRepository(),
        ),
      ],
      child: const FasoBoutikApp(),
    );
  }

  testWidgets('Le catalogue passe par un loading puis affiche les produits', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      appWithOverrides(repository: ProductRepository(delay: Duration.zero)),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pumpAndSettle();

    expect(find.text('Beurre de karité pur'), findsOneWidget);
    expect(find.textContaining('FCFA'), findsWidgets);

    await tester.scrollUntilVisible(
      find.text('Pagne Faso Dan Fani'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Pagne Faso Dan Fani'), findsOneWidget);
  });
}
