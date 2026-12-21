import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/router/app_router_key.dart';
import '../../../../config/theme/app_theme.dart';
import '../../../../core/components/content_frame.dart';
import '../../../../core/components/glass.dart';
import '../../../../core/components/net_image.dart';
import '../../../../core/components/request_view.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/responsive.dart';
import '../../../../core/funcations/router_handler.dart';
import '../../../../core/funcations/translation.dart';
import '../../../../core/repository/models/catalog_models.dart';
import '../controller/shop_bloc.dart';

/// One wide photo tile per department: one column on phones, two on tablets and in landscape.
class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: GlassAppBar(
        title: AppStrings.navShop.trans,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            tooltip: AppStrings.search.trans,
            icon: const Icon(AppIcons.search),
            onPressed: () => RouterHandler.navigate(context, AppRouterKeys.search),
          ),
        ],
      ),
      body: BlocBuilder<ShopBloc, ShopState>(
        builder: (context, state) => RequestView(
          status: state.status,
          onRetry: () => context.read<ShopBloc>().add(const ShopStarted()),
          child: ContentFrame(
            child: GridView.builder(
              padding: glassListPadding(context, horizontal: context.responsiveHorizontalPadding),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: context.isMobilePortrait ? 1 : 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                mainAxisExtent: context.isTablet ? 200 : 150,
              ),
              itemCount: state.categories.length,
              itemBuilder: (_, i) => _CategoryTile(category: state.categories[i]),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category});
  final Category category;

  @override
  Widget build(BuildContext context) {
    final name = category.name(isArabic(context));
    return Semantics(
      button: true,
      label: name,
      child: GestureDetector(
        onTap: () => RouterHandler.navigate(context, AppRouterKeys.category, queryParameters: {'id': category.id}),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.card),
          child: Stack(fit: StackFit.expand, children: [
            NetImage(category.imageUrl, radius: 0),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: AlignmentDirectional.centerStart,
                  end: AlignmentDirectional.centerEnd,
                  colors: [Color(0xD92A1C17), Color(0x002A1C17)],
                ),
              ),
            ),
            PositionedDirectional(
              start: 22,
              top: 0,
              bottom: 0,
              child: Row(children: [
                Text(name, style: displayStyle(context, 28, color: Colors.white)),
                const SizedBox(width: 10),
                const Icon(AppIcons.forward, color: AppColors.brassLight, size: 20),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}
