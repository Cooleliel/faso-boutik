import 'package:faso_boutik/features/catalog/domain/product.dart';
import 'package:flutter/material.dart';

//** Widget pour afficher l'image d'un produit */
class ProductImage extends StatelessWidget {
  const ProductImage({
    super.key,
    required this.product,

    this.size = 64,
    this.height,
    this.borderRadius = 12,
  });

  final Product product;
  final double size;
  final double? height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.asset(
        product.imagePath,
        width: size,

        height: height ?? size,
        fit: BoxFit.cover,

        errorBuilder:
            (BuildContext context, Object error, StackTrace? stackTrace) {
              return Container(
                width: size,

                height: height ?? size,
                color: Theme.of(context).colorScheme.surfaceContainerHighest,

                alignment: Alignment.center,
                child: Text(
                  product.emoji,
                  style: TextStyle(fontSize: (height ?? size) * 0.4),
                ),
              );
            },
      ),
    );
  }
}
