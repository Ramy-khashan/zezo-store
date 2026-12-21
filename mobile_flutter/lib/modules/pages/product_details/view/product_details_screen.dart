import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/empty_hint.dart';
import '../../../../core/components/glass.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/responsive.dart';
import '../../../../core/funcations/router_handler.dart';
import '../../../../core/funcations/translation.dart';
import '../../saved/controller/favorites_bloc.dart';
import '../controller/product_details_bloc.dart';
import 'widget/buy_bar.dart';
import 'widget/product_gallery.dart';
import 'widget/product_info.dart';

/// Phone portrait: gallery on top, details below, buy bar pinned at the bottom.
/// Landscape and tablets: gallery and details side by side.
class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductDetailsBloc, ProductDetailsState>(
      builder: (context, state) {
        final p = state.product;
        if (state.status == RequestStatus.failed) {
          return Scaffold(
            appBar: AppBar(),
            body: LoadError(onRetry: () => context.read<ProductDetailsBloc>().add(const ProductDetailsStarted())),
          );
        }
        if (p == null) return Scaffold(appBar: AppBar(), body: const Center(child: CircularProgressIndicator.adaptive()));

        final fav = context.select<FavoritesBloc, bool>((b) => b.state.ids.contains(p.id));
        final actions = _OverlayActions(fav: fav, productId: p.id);
        final split = context.isLandscape || context.isTablet;

        if (split) {
          return Scaffold(
            body: Row(children: [
              Expanded(
                flex: 5,
                child: Stack(fit: StackFit.expand, children: [
                  ProductGallery(product: p),
                  SafeArea(child: Padding(padding: const EdgeInsets.all(8), child: actions)),
                ]),
              ),
              Expanded(
                flex: context.isTablet ? 4 : 5,
                child: SafeArea(
                  left: false,
                  child: Column(children: [
                    Expanded(child: SingleChildScrollView(child: ProductInfo(product: p))),
                    BuyBar(product: p, quantity: state.quantity),
                  ]),
                ),
              ),
            ]),
          );
        }

        return Scaffold(
          body: CustomScrollView(slivers: [
            SliverAppBar(
              expandedHeight: context.screenWidth * 1.12,
              pinned: true,
              stretch: true,
              automaticallyImplyLeading: false,
              backgroundColor: context.palette.background,
              titleSpacing: 0,
              title: actions,
              flexibleSpace: FlexibleSpaceBar(stretchModes: const [StretchMode.zoomBackground], background: ProductGallery(product: p)),
            ),
            SliverToBoxAdapter(child: ProductInfo(product: p)),
          ]),
          bottomNavigationBar: BuyBar(product: p, quantity: state.quantity),
        );
      },
    );
  }
}

class _OverlayActions extends StatelessWidget {
  const _OverlayActions({required this.fav, required this.productId});
  final bool fav;
  final String productId;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(children: [
        GlassIconButton(icon: AppIcons.back, tooltip: AppStrings.back.trans, onPressed: () => RouterHandler.pop(context)),
        const Spacer(),
        GlassIconButton(
          icon: fav ? AppIcons.savedFill : AppIcons.saved,
          color: fav ? context.palette.sale : null,
          tooltip: (fav ? AppStrings.unsave : AppStrings.save).trans,
          onPressed: () => context.read<FavoritesBloc>().add(FavoriteToggled(productId)),
        ),
      ]),
    );
  }
}
