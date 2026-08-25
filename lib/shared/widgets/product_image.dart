import 'package:faso_boutik/features/catalog/domain/product.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ProductImage extends StatelessWidget {
  ProductImage({
    super.key,
    required this.product,
    this.size = 64,
    this.borderRadius = 12,
  });

  final Product product;
  final double size;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.asset(
        product.imagePath,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          width: size,
          height: size,
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          alignment: Alignment.center,
          child: Text(product.emoji, style: TextStyle(fontSize: size * 0.5)),
        ),
      ),
    );
  }
}
