import 'package:faso_boutik/features/cart/domain/cart_state.dart';
import 'package:faso_boutik/features/cart/presentation/providers/cart_providers.dart';
import 'package:faso_boutik/shared/widgets/product_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final CartState cart = ref.watch(cartProvider);
    TextTheme text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon panier'),
        actions: <Widget>[
          if (!cart.isEmpty)
            IconButton(
              tooltip: 'Vider le panier',
              icon: Icon(Icons.delete_outline),
              onPressed: () => ref.read(cartProvider.notifier).clear(),
            ),
        ],
      ),
      body: cart.isEmpty
          ? const Center(
              child: Text(
                'Ton panier est vide. \nParcours la boutique!',
                textAlign: TextAlign.center,
              ),
            )
          : Column(
              children: <Widget>[
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: cart.items.length,
                    itemBuilder: (BuildContext context, int index) {
                      final CartItem item = cart.items[index];
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Row(
                            children: <Widget>[
                              ProductImage(product: item.product, size: 56),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      item.product.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: text.titleSmall?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      item.product.displayPrice,
                                      style: text.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: 'Diminuer',
                                onPressed: () => ref
                                    .read(cartProvider.notifier)
                                    .decrement(item.product.id),
                                icon: Icon(Icons.remove_circle_outline),
                              ),
                              Text('${item.quantity}', style: text.titleMedium),
                              IconButton(
                                tooltip: 'Augmenter',
                                onPressed: () => ref
                                    .read(cartProvider.notifier)
                                    .add(item.product),
                                icon: Icon(Icons.add_circle_outline),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text('Total', style: text.titleMedium),
                        Text(
                          cart.displayTotal,
                          style: text.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
