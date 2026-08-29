import 'package:faso_boutik/features/cart/presentation/providers/cart_providers.dart';
import 'package:faso_boutik/features/favorites/presentation/providers/favorites_providers.dart';
import 'package:faso_boutik/features/profile/domain/user_profile.dart';
import 'package:faso_boutik/features/profile/presentation/providers/profile_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final UserProfile profile = ref.watch(profileProvider);
    final int favoritesCount = ref.watch(favoritesProvider).length;
    final int cartCount = ref.watch(cartCountProvider);
    final TextTheme text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Mon profil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Center(
            child: CircleAvatar(
              radius: 44,
              child: Text(profile.initials, style: text.headlineMedium),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              profile.fullName,
              style: text.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          Center(
            child: Text(
              'Membre depuis ${profile.memberSince}',
              style: text.bodySmall,
            ),
          ),
          const SizedBox(height: 24),
          Card(
            child: Column(
              children: <Widget>[
                ListTile(
                  leading: const Icon(Icons.mail_outline),
                  title: const Text('Email'),
                  subtitle: Text(profile.email),
                ),
                ListTile(
                  leading: const Icon(Icons.location_on_outlined),
                  title: const Text('Ville'),
                  subtitle: Text(profile.city),
                ),
                ListTile(
                  leading: const Icon(Icons.favorite_outline),
                  title: const Text('Favoris'),
                  subtitle: Text('$favoritesCount produit(s)'),
                ),
                ListTile(
                  leading: const Icon(Icons.shopping_cart_outlined),
                  title: const Text('Articles au panier'),
                  subtitle: Text('$cartCount article(s)'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
