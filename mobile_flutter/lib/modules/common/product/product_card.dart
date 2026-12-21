import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../config/router/app_router_key.dart';
import '../../../core/components/net_image.dart';
import '../../../core/components/price_tag.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/funcations/router_handler.dart';
import '../../../core/funcations/translation.dart';
import '../../../core/repository/models/catalog_models.dart';
import '../../pages/saved/controller/favorites_bloc.dart';

/// Photo-first card: the image carries it, text stays small and quiet below.
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, this.width});
  final Product product;
  final double? width;

  /// Text area under the 4:5 photo (name on two lines + price).
  static double textHeight(BuildContext context) => 10 + 68 * MediaQuery.textScalerOf(context).scale(1);

  @override
  Widget build(BuildContext context) {
    final ar = isArabic(context);
    final p = context.palette;
    final fav = context.select<FavoritesBloc, bool>((b) => b.state.ids.contains(product.id));

    return SizedBox(
      width: width,
      child: Semantics(
        button: true,
        label: product.name(ar),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.image),
          onTap: () => RouterHandler.navigate(context, AppRouterKeys.product, queryParameters: {'id': product.id}),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            AspectRatio(
              aspectRatio: 4 / 5,
              child: Stack(fit: StackFit.expand, children: [
                Hero(tag: 'product-${product.id}', child: NetImage(product.cover)),
                if (!product.inStock)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.image),
                    child: ColoredBox(color: p.background.withValues(alpha: .45)),
                  ),
                PositionedDirectional(
                  top: 8,
                  start: 8,
                  child: product.inStock
                      ? (product.onSale ? _Tag('-${product.discountPercent}%', color: p.sale) : const SizedBox())
                      : _Tag(AppStrings.soldOut.trans, color: AppColors.oud),
                ),
                PositionedDirectional(
                  top: 4,
                  end: 4,
                  child: IconButton(
                    tooltip: (fav ? AppStrings.unsave : AppStrings.save).trans,
                    style: IconButton.styleFrom(backgroundColor: p.surface.withValues(alpha: .88), minimumSize: const Size(40, 40)),
                    icon: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 180),
                      transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
                      child: Icon(fav ? AppIcons.savedFill : AppIcons.saved, key: ValueKey(fav), size: 20, color: fav ? p.sale : p.text),
                    ),
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      context.read<FavoritesBloc>().add(FavoriteToggled(product.id));
                    },
                  ),
                ),
              ]),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(product.name(ar), maxLines: 2, overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500, height: 1.35)),
                const SizedBox(height: 4),
                PriceTag(price: product.price, salePrice: product.salePrice, size: 14.5),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag(this.text, {required this.color});
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(AppRadius.pill)),
        child: Text(text, textDirection: TextDirection.ltr, style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w700)),
      );
}
