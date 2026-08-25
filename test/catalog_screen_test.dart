import 'package:faso_boutik/app/app.dart';
import 'package:faso_boutik/features/catalog/data/product_repository.dart';
import 'package:faso_boutik/features/catalog/presentation/providers/product_provider.dart';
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
    expect(find.text('Pagne Faso Dan Fani'), findsOneWidget);
    expect(find.textContaining('FCFA'), findsWidgets);
  });
}
