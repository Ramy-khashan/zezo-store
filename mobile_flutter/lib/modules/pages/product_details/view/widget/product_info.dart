import 'package:flutter/material.dart';

import '../../../../../config/router/app_router_key.dart';
import '../../../../../config/theme/app_theme.dart';
import '../../../../../core/components/price_tag.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/format.dart';
import '../../../../../core/funcations/router_handler.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../../core/repository/models/catalog_models.dart';

class ProductInfo extends StatelessWidget {
  const ProductInfo({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    final p = product;
    final ar = isArabic(context);
    final c = context.palette;
    final t = Theme.of(context).textTheme;
    final lowStock = p.inStock && p.stock <= 10;
    final stockColor = !p.inStock ? c.sale : (lowStock ? c.accentText : c.success);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 32),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (p.category != null) Text(p.category!.name(ar), style: t.bodyMedium?.copyWith(color: c.accentText, fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        Text(p.name(ar), style: displayStyle(context, 27)),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(child: PriceTag(price: p.price, salePrice: p.salePrice, size: 20)),
          if (p.onSale)
            Text(AppStrings.youSave.transNamed({'amount': money(p.price - p.finalPrice)}),
                style: t.bodySmall?.copyWith(color: c.sale, fontWeight: FontWeight.w600)),
        ]),
        const SizedBox(height: 14),
        Row(children: [
          Icon(p.inStock ? AppIcons.inStock : AppIcons.outOfStock, size: 18, color: stockColor),
          const SizedBox(width: 6),
          Text(
            !p.inStock
                ? AppStrings.soldOut.trans
                : lowStock
                    ? AppStrings.onlyLeft.transNamed({'count': '${p.stock}'})
                    : AppStrings.inStock.trans,
            style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w600, color: stockColor),
          ),
        ]),
        const SizedBox(height: 22),
        const Divider(),
        const SizedBox(height: 22),
        Text(AppStrings.aboutPiece.trans, style: t.titleMedium),
        const SizedBox(height: 8),
        Text(p.description(ar) ?? '', style: t.bodyLarge?.copyWith(color: c.muted)),
        const SizedBox(height: 24),
        _Perk(icon: AppIcons.truck, text: AppStrings.perkDelivery.trans),
        _Perk(icon: AppIcons.cash, text: AppStrings.perkCash.trans),
        _Perk(icon: AppIcons.support, text: AppStrings.perkChat.trans, onTap: () => RouterHandler.navigate(context, AppRouterKeys.support)),
      ]),
    );
  }
}

class _Perk extends StatelessWidget {
  const _Perk({required this.icon, required this.text, this.onTap});
  final IconData icon;
  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 9),
          child: Row(children: [
            Icon(icon, size: 22, color: context.palette.accent),
            const SizedBox(width: 12),
            Expanded(child: Text(text, style: Theme.of(context).textTheme.bodyMedium)),
            if (onTap != null) Icon(AppIcons.chevron, size: 18, color: context.palette.muted),
          ]),
        ),
      );
}
