import 'package:hive_ce/hive.dart';

abstract class FavoritesRepository {
  Set<String> load();
  Future<void> save(Set<String> ids);
}

class HiveFavoritesRepository implements FavoritesRepository {
  HiveFavoritesRepository(this._box);

  final Box<dynamic> _box;

  static const String boxName = 'favorites';
  static const String _key = 'ids';

  @override
  Set<String> load() {
    final List<dynamic> stored =
        _box.get(_key, defaultValue: <dynamic>[]) as List<dynamic>;
    return stored.cast<String>().toSet();
  }

  @override
  Future<void> save(Set<String> ids) {
    return _box.put(_key, ids.toList());
  }
}

class InMemoryFavoritesRepository implements FavoritesRepository {
  Set<String> _ids = <String>{};

  @override
  Set<String> load() => _ids;

  @override
  Future<void> save(Set<String> ids) async {
    _ids = ids;
  }
}
