import 'package:flutter/material.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/funcations/responsive.dart';
import '../../../../../core/repository/models/catalog_models.dart';
import '../../../../common/product/product_card.dart';

class FeaturedRow extends StatelessWidget {
  const FeaturedRow({super.key, required this.products});
  final List<Product>? products;

  @override
  Widget build(BuildContext context) {
    final items = products;
    final w = context.isTablet ? 200.0 : 168.0;
    return SizedBox(
      height: w * 5 / 4 + ProductCard.textHeight(context),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: context.responsiveHorizontalPadding),
        itemCount: items?.length ?? 3,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (_, i) => items == null
            ? Align(
                alignment: Alignment.topCenter,
                child: Container(
                  width: w,
                  height: w * 5 / 4,
                  decoration: BoxDecoration(color: context.palette.sand.withValues(alpha: .7), borderRadius: BorderRadius.circular(AppRadius.image)),
                ),
              )
            : ProductCard(product: items[i], width: w),
      ),
    );
  }
}
