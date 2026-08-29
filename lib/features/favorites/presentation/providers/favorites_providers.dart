import 'package:faso_boutik/features/favorites/data/favorites_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final Provider<FavoritesRepository> favoritesRepositoryProvider =
    Provider<FavoritesRepository>((Ref ref) {
      throw UnimplementedError(
        'Surchargé dans main() avec HiveFavoritesRepository',
      );
    });

class FavoritesNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() {
    return ref.watch(favoritesRepositoryProvider).load();
  }

  void toggle(String productId) {
    final Set<String> next = Set<String>.from(state);
    if (!next.remove(productId)) {
      next.add(productId);
    }
    state = next;
    ref.read(favoritesRepositoryProvider).save(next);
  }

  bool isFavorite(String productId) => state.contains(productId);
}

final NotifierProvider<FavoritesNotifier, Set<String>> favoritesProvider =
    NotifierProvider<FavoritesNotifier, Set<String>>(FavoritesNotifier.new);
