import 'package:faso_boutik/features/catalog/domain/product.dart';
import 'package:faso_boutik/shared/widgets/product_image.dart';
import 'package:flutter/material.dart';

//** Widget pour afficher une carte de produit */
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,

    required this.onTap,
    this.trailing,
  });

  final Product product;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,

      child: InkWell(
        onTap: onTap,

        child: Padding(
          padding: const EdgeInsets.all(12),

          child: Row(
            children: [
              Hero(
                tag: 'product-${product.id}',
                child: ProductImage(product: product, size: 64),
              ),
              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,

                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,

                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(product.category.label, style: textTheme.bodySmall),

                    const SizedBox(height: 4),
                    Text(
                      product.displayPrice,

                      style: textTheme.titleSmall?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              ?trailing,
            ],
          ),
        ),
      ),
    );
  }
}
