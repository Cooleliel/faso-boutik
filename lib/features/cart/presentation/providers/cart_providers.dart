import 'package:faso_boutik/features/cart/domain/cart_state.dart';
import 'package:faso_boutik/features/catalog/domain/product.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartNotifier extends Notifier<CartState> {
  @override
  CartState build() {
    return const CartState();
  }

  void add(Product product) {
    final int index = state.items.indexWhere(
      (CartItem item) => item.product.id == product.id,
    );

    if (index == -1) {
      state = CartState(
        items: <CartItem>[
          ...state.items,
          CartItem(product: product, quantity: 1),
        ],
      );
      return;
    }
    _updateQuantity(index, state.items[index].quantity + 1);
  }

  void decrement(String productId) {
    final int index = state.items.indexWhere(
      (CartItem item) => item.product.id == productId,
    );
    if (index == -1) {
      return;
    }

    final int newQuantity = state.items[index].quantity - 1;
    if (newQuantity <= 0) {
      removeLine(productId);
      return;
    }
    _updateQuantity(index, newQuantity);
  }

  void removeLine(String productId) {
    state = CartState(
      items: state.items
          .where((CartItem item) => item.product.id != productId)
          .toList(),
    );
  }

  void clear() {
    state = const CartState();
  }

  void _updateQuantity(int index, int quantity) {
    final List<CartItem> items = List<CartItem>.of(state.items);
    items[index] = items[index].copyWith(quantity: quantity);
    state = CartState(items: items);
  }
}

final NotifierProvider<CartNotifier, CartState> cartProvider =
    NotifierProvider<CartNotifier, CartState>(CartNotifier.new);

final Provider<int> cartCountProvider = Provider<int>((Ref ref) {
  return ref.watch(cartProvider).totalItems;
});
