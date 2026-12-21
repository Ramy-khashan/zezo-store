import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/router/app_router_key.dart';
import '../../../../config/theme/app_theme.dart';
import '../../../../core/components/empty_hint.dart';
import '../../../../core/components/section_header.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/responsive.dart';
import '../../../../core/funcations/router_handler.dart';
import '../../../../core/funcations/translation.dart';
import '../../../common/product/products_grid.dart';
import '../controller/home_bloc.dart';
import 'widget/category_strip.dart';
import 'widget/featured_row.dart';
import 'widget/hero_carousel.dart';
import 'widget/search_pill.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          final loading = state.status == RequestStatus.loading;
          return RefreshIndicator.adaptive(
            onRefresh: () async {
              final bloc = context.read<HomeBloc>()..add(const HomeRefreshed());
              await bloc.stream.firstWhere((s) => s.status != RequestStatus.loading);
            },
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
              slivers: [
                SliverSafeArea(bottom: false, sliver: SliverToBoxAdapter(child: _TopBar())),
                const SliverToBoxAdapter(child: SearchPill()),
                if (state.status == RequestStatus.failed)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: LoadError(onRetry: () => context.read<HomeBloc>().add(const HomeRefreshed())),
                  )
                else ...[
                  SliverToBoxAdapter(child: HeroCarousel(banners: loading ? null : state.banners)),
                  SliverToBoxAdapter(child: SectionHeader(AppStrings.shopByCategory.trans)),
                  SliverToBoxAdapter(child: CategoryStrip(categories: loading ? null : state.categories)),
                  SliverToBoxAdapter(child: SectionHeader(AppStrings.featured.trans)),
                  SliverToBoxAdapter(child: FeaturedRow(products: loading ? null : state.featured)),
                  SliverToBoxAdapter(child: SectionHeader(AppStrings.newIn.trans)),
                  if (loading) const ProductsGridSkeleton() else ProductsGrid(products: state.latest, horizontalPadding: context.responsiveHorizontalPadding),
                ],
                SliverToBoxAdapter(child: SizedBox(height: bottom + 24)),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(context.responsiveHorizontalPadding + 4, 10, 8, 4),
      child: Row(children: [
        Text('Zezo', style: wordmarkStyle(30, context.palette.text)),
        const Spacer(),
        IconButton(
          tooltip: AppStrings.chatWithUs.trans,
          icon: const Icon(AppIcons.chat),
          onPressed: () => RouterHandler.navigate(context, AppRouterKeys.support),
        ),
      ]),
    );
  }
}
