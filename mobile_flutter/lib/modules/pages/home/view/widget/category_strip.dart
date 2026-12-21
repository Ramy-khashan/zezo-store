import 'package:flutter/material.dart';

import '../../../../../config/router/app_router_key.dart';
import '../../../../../core/components/net_image.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/funcations/responsive.dart';
import '../../../../../core/funcations/router_handler.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../../core/repository/models/catalog_models.dart';

class CategoryStrip extends StatelessWidget {
  const CategoryStrip({super.key, required this.categories});
  final List<Category>? categories;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final items = categories;
    final size = context.isTablet ? 92.0 : 76.0;
    return SizedBox(
      height: size + 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: context.responsiveHorizontalPadding),
        itemCount: items?.length ?? 4,
        separatorBuilder: (_, __) => const SizedBox(width: 18),
        itemBuilder: (_, i) {
          final c = items?[i];
          return InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: c == null ? null : () => RouterHandler.navigate(context, AppRouterKeys.category, queryParameters: {'id': c.id}),
            child: SizedBox(
              width: size,
              child: Column(children: [
                Container(
                  width: size,
                  height: size,
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: p.accent.withValues(alpha: .6))),
                  child: ClipOval(child: c == null ? ColoredBox(color: p.sand) : NetImage(c.imageUrl, radius: 0)),
                ),
                const SizedBox(height: 8),
                Text(c?.name(isArabic(context)) ?? '', maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: p.text, fontWeight: FontWeight.w600)),
              ]),
            ),
          );
        },
      ),
    );
  }
}
