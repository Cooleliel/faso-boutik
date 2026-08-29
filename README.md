# Faso Boutik 🛍️

![CI](https://github.com/Cooleliel/faso-boutik/actions/workflows/ci.yml/badge.svg)

Boutique e-commerce d'artisanat burkinabè — pagnes Faso Dan Fani, chapeaux de
Saponé, bronzes de Ouagadougou, livres, karité... Application Flutter réalisée
dans le cadre du projet de certification « App e-commerce avec Riverpod ».

## Captures d'écran

| Catalogue | Filtres & tri | Détail |
|---|---|---|
| ![Catalogue](docs/screenshots/01-catalogue.png) | ![Filtres](docs/screenshots/02-filtres.png) | ![Détail](docs/screenshots/03-detail.png) |

| Panier | Favoris | Profil |
|---|---|---|
| ![Panier](docs/screenshots/04-panier.png) | ![Favoris](docs/screenshots/05-favoris.png) | ![Profil](docs/screenshots/06-profil.png) |

## Lancer l'application

```bash
git clone https://github.com/Cooleliel/faso-boutik.git
cd faso-boutik
flutter pub get
flutter run
```

## Lancer les tests

```bash
flutter analyze   # 0 issue
flutter test      # 11 tests (+ 1 test skippé documenté, voir « Choix assumés »)
```

## Correspondance exigences → implémentation

### Fonctionnalités obligatoires

| Exigence | Implémentation | Vérifié par |
|---|---|---|
| Catalogue (liste + détail) | `features/catalog/presentation/screens/` — `catalog_screen.dart`, `product_detail_screen.dart` (route `/product/:id`) | `catalog_screen_test.dart` |
| Panier (ajout, suppression, quantité) | `features/cart/` — `CartNotifier` (quantités, total, badge), écran avec +/− et vidage | `cart_notifier_test.dart` |
| Favoris **persistés localement** | `features/favorites/` — `hive_ce`, `FavoritesRepository` injectable ; les favoris survivent au redémarrage de l'app | `favorites_notifier_test.dart` |
| Filtrage et tri | `filter_providers.dart` — recherche, `FilterChip` par catégorie, tri (nom, prix ±) combinés dans `filteredProductsProvider` | `catalog_filters_test.dart` |
| Écran de profil (mock) | `features/profile/` — identité mock + statistiques vivantes (favoris, panier) composées depuis les autres providers | `app_shell_test.dart` |

### Exigences techniques

| Exigence | Implémentation |
|---|---|
| Riverpod exclusivement | Aucun `setState` métier, aucun autre gestionnaire d'état. **Note API** : l'énoncé cite `StateNotifierProvider` — API historique de Riverpod, officiellement remplacée par `Notifier`/`AsyncNotifier` (même rôle, API moderne recommandée par la documentation Riverpod), utilisée ici. |
| Au moins 5 providers distincts | **10 providers** — détail ci-dessous |
| Logique métier hors des widgets (couches) | Clean architecture par feature : `domain` (Dart pur), `data` (repositories), `presentation` (providers + écrans). Les notifiers sont testés via `ProviderContainer`, **sans aucun widget** |
| États de chargement et d'erreur dans l'UI | `AsyncValue.when(loading/error/data)` sur catalogue, détail et favoris ; état d'erreur avec bouton « Réessayer » (`ref.invalidate`) |
| `AsyncValue` pour l'asynchrone | `productsProvider`, `productProvider(id)`, `filteredProductsProvider` exposent des `AsyncValue<...>` |
| Données mockées (JSON local ou fake API) | `assets/data/products.json` (18 produits, 5 catégories) + **latence simulée de 800 ms** dans le repository pour rendre les états de chargement réels et visibles |

## Les 10 providers

| Provider | Type | Rôle |
|---|---|---|
| `productRepositoryProvider` | `Provider` | Fournit le repository (surchargé dans les tests) |
| `productsProvider` | `FutureProvider` | Catalogue complet en `AsyncValue` |
| `productProvider(id)` | `FutureProvider.family` | Un produit par id (écran détail) |
| `filtersProvider` | `NotifierProvider` | Recherche, catégorie, tri (état mutable) |
| `filteredProductsProvider` | `Provider` dérivé | Combine catalogue + filtres, recalcul automatique |
| `cartProvider` | `NotifierProvider` | Panier : ajout, décrément, suppression, vidage |
| `cartCountProvider` | `Provider` dérivé | Compteur d'articles (badge de l'onglet) |
| `favoritesRepositoryProvider` | `Provider` | Persistance Hive (surchargé : mémoire dans les tests, Hive dans `main`) |
| `favoritesProvider` | `NotifierProvider` | Ids favoris, écriture Hive à chaque toggle |
| `profileProvider` | `Provider` | Profil utilisateur mock |

Le choix du type suit un critère unique : *qui écrit dans cet état ?* Un état
mué par l'utilisateur (panier, filtres, favoris) est un `Notifier` ; un état
calculé depuis une source est un `Provider`/`FutureProvider`.

## Architecture

Feature-first à l'extérieur, clean architecture à l'intérieur de chaque feature :

```
lib/
├── app/                    # racine : app.dart, router (GoRouter), coquille à onglets
├── features/
│   ├── catalog/
│   │   ├── data/           # ProductRepository (JSON + latence simulée)
│   │   ├── domain/         # Product (Dart pur, zéro import Flutter)
│   │   └── presentation/   # providers/, screens/, widgets/
│   ├── cart/               # domain (CartState pur) + presentation
│   ├── favorites/          # data (Hive + interface) + presentation
│   └── profile/            # domain + presentation
├── shared/                 # enums partagés
└── widgets/                # widgets transverses (ProductImage...)
```

- **Règle de pureté du domaine** : `domain/` est compilable sans Flutter,
  Riverpod ni Hive. Les totaux du panier, le formatage FCFA, les filtres
  sont de la logique pure, testée sans widget.
- **Navigation** : GoRouter avec `StatefulShellRoute.indexedStack` — 4 onglets
  (Boutique, Favoris, Panier badgé, Profil) qui conservent chacun leur état ;
  le détail produit se pousse au-dessus des onglets (`parentNavigatorKey`).
  Passage de paramètres par `pathParameters` + lookup local (URL autosuffisante).
- **Injection** : repositories fournis par providers et surchargés dans les
  tests (`overrideWithValue`) — bundle d'assets factice, latence nulle,
  favoris en mémoire.

## Choix assumés et limites connues

- **`hive_ce`** plutôt que `hive` : le package Hive historique n'est plus
  maintenu ; Hive Community Edition est sa continuation active.
- **Latence simulée** (800 ms) : joue le rôle d'une fake API pour rendre les
  états `loading` observables ; injectable et mise à zéro dans les tests.
- **Un test widget skippé** (navigation catalogue → détail) : instable en
  suite complète (interaction décodage d'images réelles / boucle de frames
  du harnais de test), documenté dans le code, à instruire — le parcours est
  couvert manuellement et l'écran détail l'est par ses providers.
- **Bonus animation panier** : non réalisé (hors périmètre obligatoire),
  noté au backlog.

## Tests (11 + 1 skippé)

- `product_model_test.dart` — désérialisation défensive (nominal + erreurs)
- `product_repository_test.dart` — bundle factice + intégrité de l'asset réel
  (18 produits, ids uniques, 5 catégories) : toute corruption du JSON casse la CI
- `catalog_filters_test.dart` — recherche, filtre + tri combinés, retour à « Toutes »
- `catalog_screen_test.dart` — loading → données, scroll dans la liste paresseuse
- `cart_notifier_test.dart` — quantités, totaux, suppression (via `ProviderContainer`, zéro widget)
- `favorites_notifier_test.dart` — toggle + **persistance vérifiée** (état rechargé au démarrage)
- `app_shell_test.dart` — navigation des 4 onglets

L'intégration continue (`.github/workflows/ci.yml`) exécute `flutter analyze`
puis `flutter test` à chaque push et pull request vers `main`.
