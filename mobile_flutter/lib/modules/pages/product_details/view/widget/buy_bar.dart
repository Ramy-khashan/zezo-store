import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../config/router/app_router_key.dart';
import '../../../../../core/components/app_button.dart';
import '../../../../../core/components/glass.dart';
import '../../../../../core/components/quantity_stepper.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_enum.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/format.dart';
import '../../../../../core/funcations/router_handler.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../../core/repository/models/catalog_models.dart';
import '../../../../common/navbar/controller/navbar_bloc.dart';
import '../../../cart/controller/cart_bloc.dart';
import '../../controller/product_details_bloc.dart';

class BuyBar extends StatelessWidget {
  const BuyBar({super.key, required this.product, required this.quantity});
  final Product product;
  final int quantity;

  void _add(BuildContext context) {
    HapticFeedback.mediumImpact();
    context.read<CartBloc>().add(CartItemAdded(product, quantity));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(AppStrings.addedToBag.trans),
        action: SnackBarAction(
          label: AppStrings.viewBag.trans,
          onPressed: () {
            context.read<NavbarBloc>().add(const NavbarTabSelected(NavbarTabs.bag));
            RouterHandler.navigate(context, AppRouterKeys.mainLayout, routerType: RouterType.goName);
          },
        ),
      ));
  }

  @override
  Widget build(BuildContext context) {
    final p = product;
    return Glass(
      border: false,
      child: DecoratedBox(
        decoration: BoxDecoration(border: Border(top: BorderSide(color: context.palette.border.withValues(alpha: .7), width: .6))),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Row(children: [
              if (p.inStock) ...[
                QuantityStepper(
                  value: quantity,
                  max: p.stock,
                  canRemove: false,
                  onChanged: (v) => context.read<ProductDetailsBloc>().add(ProductQuantityChanged(v)),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: AppButton(
                  text: p.inStock ? '${AppStrings.addToBag.trans}  ·  ${money(p.finalPrice * quantity)}' : AppStrings.soldOut.trans,
                  onTap: p.inStock ? () => _add(context) : null,
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
