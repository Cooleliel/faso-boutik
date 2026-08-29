import 'package:faso_boutik/features/favorites/data/favorites_repository.dart';
import 'package:faso_boutik/features/favorites/presentation/providers/favorites_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  ProviderContainer makeContainer(FavoritesRepository repository) {
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        favoritesRepositoryProvider.overrideWithValue(repository),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  test('toggle ajoute, retire, et persiste dans le repository', () {
    final InMemoryFavoritesRepository repository =
        InMemoryFavoritesRepository();
    final ProviderContainer container = makeContainer(repository);

    container.read(favoritesProvider.notifier).toggle('pagne');
    expect(container.read(favoritesProvider), <String>{'pagne'});
    expect(repository.load(), <String>{'pagne'});

    container.read(favoritesProvider.notifier).toggle('pagne');
    expect(container.read(favoritesProvider), isEmpty);
    expect(repository.load(), isEmpty);
  });

  test('build recharge les favoris persistés au démarrage', () {
    final InMemoryFavoritesRepository repository =
        InMemoryFavoritesRepository();
    repository.save(<String>{'savon'});
    final ProviderContainer container = makeContainer(repository);

    expect(container.read(favoritesProvider), <String>{'savon'});
  });
}
