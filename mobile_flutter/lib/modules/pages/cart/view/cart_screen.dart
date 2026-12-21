import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/router/app_router_key.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/components/empty_hint.dart';
import '../../../../core/components/glass.dart';
import '../../../../core/components/net_image.dart';
import '../../../../core/components/price_tag.dart';
import '../../../../core/components/quantity_stepper.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constant.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/format.dart';
import '../../../../core/funcations/router_handler.dart';
import '../../../../core/funcations/translation.dart';
import '../../../common/navbar/controller/navbar_bloc.dart';
import '../controller/cart_bloc.dart';

/// Narrow: lines, totals, and a checkout button above the tab bar.
/// Wide (tablet / landscape): lines on one side, a glass summary card on the other.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: GlassAppBar(title: AppStrings.bagTitle.trans, automaticallyImplyLeading: false),
      body: BlocBuilder<CartBloc, CartState>(builder: (context, cart) {
        if (cart.isEmpty) {
          return EmptyHint(
            icon: AppIcons.bag,
            title: AppStrings.bagEmpty.trans,
            body: AppStrings.bagEmptyBody.trans,
            actionLabel: AppStrings.startShopping.trans,
            onAction: () => context.read<NavbarBloc>().add(const NavbarTabSelected(NavbarTabs.home)),
          );
        }
        final insets = MediaQuery.paddingOf(context);
        return LayoutBuilder(builder: (context, c) {
          final wide = c.maxWidth >= 760;
          final lines = [
            if (cart.shipping > 0) _FreeShippingHint(remaining: cart.untilFreeShipping),
            for (final l in cart.lines) _CartLineTile(line: l),
          ];
          if (wide) {
            return Padding(
              padding: EdgeInsets.fromLTRB(24, insets.top + 12, 24, insets.bottom + 16),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: ListView(children: lines)),
                const SizedBox(width: 24),
                SizedBox(width: 340, child: Glass(borderRadius: BorderRadius.circular(AppRadius.card), padding: const EdgeInsets.all(20), child: _Summary(cart: cart, withButton: true))),
              ]),
            );
          }
          return ListView(
            padding: EdgeInsets.fromLTRB(16, insets.top + 8, 16, insets.bottom + 24),
            children: [
              ...lines,
              const SizedBox(height: 8),
              const Divider(),
              const SizedBox(height: 12),
              _Summary(cart: cart, withButton: true),
            ],
          );
        });
      }),
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary({required this.cart, required this.withButton});
  final CartState cart;
  final bool withButton;

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      SummaryRow(label: AppStrings.subtotal.trans, value: money(cart.subtotal)),
      SummaryRow(label: AppStrings.delivery.trans, value: cart.shipping == 0 ? AppStrings.free.trans : money(cart.shipping)),
      const SizedBox(height: 6),
      SummaryRow(label: AppStrings.total.trans, value: money(cart.total), strong: true),
      if (withButton) ...[
        const SizedBox(height: 16),
        AppButton(text: AppStrings.checkout.trans, onTap: () => RouterHandler.navigate(context, AppRouterKeys.checkout)),
      ],
    ]);
  }
}

class _CartLineTile extends StatelessWidget {
  const _CartLineTile({required this.line});
  final CartLine line;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final bloc = context.read<CartBloc>();
    return Dismissible(
      key: ValueKey(line.product.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => bloc.add(CartQuantityChanged(line.product.id, 0)),
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsetsDirectional.only(end: 24),
        decoration: BoxDecoration(color: p.sale.withValues(alpha: .08), borderRadius: BorderRadius.circular(AppRadius.image)),
        child: Icon(AppIcons.trash, color: p.sale),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          GestureDetector(
            onTap: () => RouterHandler.navigate(context, AppRouterKeys.product, queryParameters: {'id': line.product.id}),
            child: SizedBox(width: 92, height: 115, child: NetImage(line.product.cover, radius: 14)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(line.product.name(isArabic(context)), maxLines: 2, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 4),
              PriceTag(price: line.product.price, salePrice: line.product.salePrice, size: 14),
              const SizedBox(height: 10),
              QuantityStepper(
                compact: true,
                value: line.quantity,
                max: line.product.stock > 0 ? line.product.stock : null,
                onChanged: (v) => bloc.add(CartQuantityChanged(line.product.id, v)),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _FreeShippingHint extends StatelessWidget {
  const _FreeShippingHint({required this.remaining});
  final double remaining;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final progress = (1 - remaining / AppConstants.freeShippingFrom).clamp(0.0, 1.0);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: p.field, borderRadius: BorderRadius.circular(AppRadius.control)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(AppIcons.truck, size: 20, color: p.accent),
          const SizedBox(width: 10),
          Expanded(
            child: Text(AppStrings.freeShippingHint.transNamed({'amount': money(remaining)}),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500)),
          ),
        ]),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(value: progress, minHeight: 4, backgroundColor: p.border, color: p.accent),
        ),
      ]),
    );
  }
}
