import 'package:faso_boutik/app/app.dart';
import 'package:faso_boutik/features/catalog/data/product_repository.dart';
import 'package:faso_boutik/features/catalog/presentation/providers/product_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget appWithOverrides({required ProductRepository repository}) {
    return ProviderScope(
      overrides: [productRepositoryProvider.overrideWithValue(repository)],
      child: const FasoBoutikApp(),
    );
  }

  testWidgets('Le catalogue passe par un loading puis affiche les produits', (
    tester,
  ) async {
    await tester.pumpWidget(
      appWithOverrides(repository: ProductRepository(delay: Duration.zero)),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pumpAndSettle();
    //** Tri par défaut A -> Z : le premier produit visible est connu. */
    expect(find.text('Beurre de karité pur'), findsOneWidget);
    expect(find.textContaining('FCFA'), findsWidgets);

    //** Un produit hors viewport n'existe pas dans l'arbre (builder paresseux),
    //** */ on défile jusqu'à lui avant d'asserter */
    await tester.scrollUntilVisible(
      find.text('Pagne Faso Dan Fani'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Pagne Faso Dan Fani'), findsOneWidget);
  });

  testWidgets('Le tap sur une carte ouvre le détail avec le bon produit', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      appWithOverrides(repository: ProductRepository(delay: Duration.zero)),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Beurre de karité pur'));
    await tester.pumpAndSettle();

    expect(find.textContaining('coopérative de femmes'), findsOneWidget);
    expect(find.text('2 500 FCFA'), findsOneWidget);
  });
}
