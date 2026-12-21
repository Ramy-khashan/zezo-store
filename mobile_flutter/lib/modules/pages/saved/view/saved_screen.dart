import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/empty_hint.dart';
import '../../../../core/components/glass.dart';
import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/responsive.dart';
import '../../../../core/funcations/service_locator.dart';
import '../../../../core/funcations/translation.dart';
import '../../../common/navbar/controller/navbar_bloc.dart';
import '../../../common/product/products_grid.dart';
import '../controller/favorites_bloc.dart';
import '../controller/saved_bloc.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SavedBloc(sl())..add(SavedIdsChanged(context.read<FavoritesBloc>().state.ids)),
      child: BlocListener<FavoritesBloc, FavoritesState>(
        listener: (context, fav) => context.read<SavedBloc>().add(SavedIdsChanged(fav.ids)),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          extendBodyBehindAppBar: true,
          appBar: GlassAppBar(title: AppStrings.navSaved.trans, automaticallyImplyLeading: false),
          body: BlocBuilder<SavedBloc, SavedState>(builder: (context, state) {
            final ids = context.watch<FavoritesBloc>().state.ids;
            if (ids.isEmpty) {
              return EmptyHint(
                icon: AppIcons.saved,
                title: AppStrings.savedEmpty.trans,
                body: AppStrings.savedEmptyBody.trans,
                actionLabel: AppStrings.browseStore.trans,
                onAction: () => context.read<NavbarBloc>().add(const NavbarTabSelected(NavbarTabs.home)),
              );
            }
            if (state.status == RequestStatus.failed && state.products.isEmpty) {
              return LoadError(onRetry: () => context.read<SavedBloc>().add(SavedIdsChanged(ids)));
            }
            return CustomScrollView(slivers: [
              SliverToBoxAdapter(child: SizedBox(height: MediaQuery.paddingOf(context).top + 12)),
              if (state.products.isEmpty)
                ProductsGridSkeleton(count: ids.length.clamp(1, 6))
              else
                ProductsGrid(products: state.products, horizontalPadding: context.responsiveHorizontalPadding),
              SliverToBoxAdapter(child: SizedBox(height: MediaQuery.paddingOf(context).bottom + 32)),
            ]);
          }),
        ),
      ),
    );
  }
}
