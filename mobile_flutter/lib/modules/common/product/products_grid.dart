import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/funcations/responsive.dart';
import '../../../core/repository/models/catalog_models.dart';
import 'product_card.dart';

/// Sliver grid: 2 columns on phones, up to 5 on wide tablets.
class ProductsGrid extends StatelessWidget {
  const ProductsGrid({super.key, required this.products, this.horizontalPadding = 16});
  final List<Product> products;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      sliver: SliverLayoutBuilder(builder: (context, constraints) {
        final cols = ResponsiveUtils.productColumns(constraints.crossAxisExtent);
        final cell = (constraints.crossAxisExtent - 14 * (cols - 1)) / cols;
        return SliverGrid.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: cols,
            mainAxisSpacing: 22,
            crossAxisSpacing: 14,
            mainAxisExtent: cell * 5 / 4 + ProductCard.textHeight(context),
          ),
          itemCount: products.length,
          itemBuilder: (_, i) => ProductCard(product: products[i]),
        );
      }),
    );
  }
}

/// Placeholder in the same shape as the cards while products load.
class ProductsGridSkeleton extends StatelessWidget {
  const ProductsGridSkeleton({super.key, this.count = 6});
  final int count;

  @override
  Widget build(BuildContext context) {
    final sand = context.palette.sand.withValues(alpha: .7);
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverLayoutBuilder(builder: (context, constraints) {
        final cols = ResponsiveUtils.productColumns(constraints.crossAxisExtent);
        final cell = (constraints.crossAxisExtent - 14 * (cols - 1)) / cols;
        Widget bar(double w) => Container(height: 12, width: w, decoration: BoxDecoration(color: sand, borderRadius: BorderRadius.circular(6)));
        return SliverGrid.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: cols,
            mainAxisSpacing: 22,
            crossAxisSpacing: 14,
            mainAxisExtent: cell * 5 / 4 + ProductCard.textHeight(context),
          ),
          itemCount: count,
          itemBuilder: (_, __) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            AspectRatio(aspectRatio: 4 / 5, child: DecoratedBox(decoration: BoxDecoration(color: sand, borderRadius: BorderRadius.circular(AppRadius.image)))),
            const SizedBox(height: 12),
            bar(cell * .7),
            const SizedBox(height: 8),
            bar(cell * .4),
          ]),
        );
      }),
    );
  }
}
