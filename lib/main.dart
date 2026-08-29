import 'package:faso_boutik/app/app.dart';
import 'package:faso_boutik/features/favorites/data/favorites_repository.dart';
import 'package:faso_boutik/features/favorites/presentation/providers/favorites_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

Future<void> main() async {
  // Requis avant tout appel de plugin antérieur à runApp.
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  final Box<dynamic> favoritesBox = await Hive.openBox<dynamic>(
    HiveFavoritesRepository.boxName,
  );

  runApp(
    ProviderScope(
      overrides: <Override>[
        favoritesRepositoryProvider.overrideWithValue(
          HiveFavoritesRepository(favoritesBox),
        ),
      ],
      child: const FasoBoutikApp(),
    ),
  );
}
