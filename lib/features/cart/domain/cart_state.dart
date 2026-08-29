import 'package:faso_boutik/features/catalog/domain/product.dart';

class CartItem {
  const CartItem({required this.product, required this.quantity});

  final Product product;
  final int quantity;

  int get subTotal => product.price * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(product: product, quantity: quantity ?? this.quantity);
  }
}

class CartState {
  const CartState({this.items = const <CartItem>[]});

  final List<CartItem> items;

  bool get isEmpty => items.isEmpty;

  int get totalItems =>
      items.fold<int>(0, (int sum, CartItem item) => sum + item.quantity);

  int get totalPrice =>
      items.fold<int>(0, (int sum, CartItem item) => sum + item.subTotal);

  String get displayTotal {
    final String digits = totalPrice.toString();
    final StringBuffer buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(' ');
      buffer.write(digits[i]);
    }
    return '$buffer FCFA';
  }
}
