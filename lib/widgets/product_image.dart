import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/app_theme.dart';

/// Shows the product image from a URL, or a nice gradient placeholder
/// (with a category icon) when no image is available / fails to load.
class ProductImage extends StatelessWidget {
  final Product product;
  final double? height;
  final BoxFit fit;

  const ProductImage({
    super.key,
    required this.product,
    this.height,
    this.fit = BoxFit.cover,
  });

  IconData _iconFor(String category) {
    switch (category) {
      case 'Skincare':
        return Icons.spa_outlined;
      case 'Makeup':
        return Icons.brush_outlined;
      case 'Haircare':
        return Icons.content_cut_outlined;
      case 'Fragrance':
        return Icons.local_florist_outlined;
      case 'Bath & Body':
        return Icons.bubble_chart_outlined;
      case 'Tools':
        return Icons.build_outlined;
      default:
        return Icons.shopping_bag_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final placeholder = Container(
      height: height,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryLight, Color(0xFFFCE4EC)],
        ),
      ),
      child: Center(
        child: Icon(
          _iconFor(product.category),
          size: 44,
          color: AppColors.primary.withOpacity(0.7),
        ),
      ),
    );

    if (product.imageUrl.trim().isEmpty) return placeholder;

    return Image.network(
      product.imageUrl,
      height: height,
      width: double.infinity,
      fit: fit,
      errorBuilder: (_, __, ___) => placeholder,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return placeholder;
      },
    );
  }
}
