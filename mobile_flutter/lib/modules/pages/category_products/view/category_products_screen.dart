import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/empty_hint.dart';
import '../../../../core/components/glass.dart';
import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/responsive.dart';
import '../../../../core/funcations/translation.dart';
import '../../../common/product/products_grid.dart';
import '../controller/category_products_bloc.dart';

/// Products in one category, with glass chips to jump between categories.
class CategoryProductsScreen extends StatelessWidget {
  const CategoryProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ar = isArabic(context);
    return BlocBuilder<CategoryProductsBloc, CategoryProductsState>(
      builder: (context, state) {
        final bloc = context.read<CategoryProductsBloc>();
        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: GlassAppBar(
            title: state.selected?.name(ar) ?? '',
            bottom: state.categories.isEmpty
                ? null
                : PreferredSize(
                    preferredSize: const Size.fromHeight(56),
                    child: SizedBox(
                      height: 56,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.fromLTRB(context.responsiveHorizontalPadding, 4, context.responsiveHorizontalPadding, 12),
                        itemCount: state.categories.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (_, i) {
                          final c = state.categories[i];
                          return ChoiceChip(label: Text(c.name(ar)), selected: c.id == state.selectedId, onSelected: (_) => bloc.add(CategorySelected(c.id)));
                        },
                      ),
                    ),
                  ),
          ),
          body: CustomScrollView(slivers: [
            SliverToBoxAdapter(child: SizedBox(height: MediaQuery.paddingOf(context).top + 8)),
            switch (state.status) {
              RequestStatus.init || RequestStatus.loading => const ProductsGridSkeleton(),
              RequestStatus.failed => SliverFillRemaining(hasScrollBody: false, child: LoadError(onRetry: () => bloc.add(CategorySelected(state.selectedId)))),
              RequestStatus.success when state.products.isEmpty => SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyHint(icon: AppIcons.box, title: AppStrings.nothingHere.trans, body: AppStrings.nothingHereBody.trans),
                ),
              RequestStatus.success => ProductsGrid(products: state.products, horizontalPadding: context.responsiveHorizontalPadding),
            },
            SliverToBoxAdapter(child: SizedBox(height: MediaQuery.paddingOf(context).bottom + 32)),
          ]),
        );
      },
    );
  }
}
