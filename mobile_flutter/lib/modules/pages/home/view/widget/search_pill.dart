import 'package:flutter/material.dart';

import '../../../../../config/router/app_router_key.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/responsive.dart';
import '../../../../../core/funcations/router_handler.dart';
import '../../../../../core/funcations/translation.dart';

/// Looks like a field, opens the search page.
class SearchPill extends StatelessWidget {
  const SearchPill({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final h = context.responsiveHorizontalPadding;
    return Padding(
      padding: EdgeInsets.fromLTRB(h, 4, h, 16),
      child: Material(
        color: p.field,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.control), side: BorderSide(color: p.border)),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.control),
          onTap: () => RouterHandler.navigate(context, AppRouterKeys.search),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            child: Row(children: [
              Icon(AppIcons.search, color: p.muted),
              const SizedBox(width: 12),
              Expanded(
                child: Text(AppStrings.searchHint.trans, overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: p.muted)),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
