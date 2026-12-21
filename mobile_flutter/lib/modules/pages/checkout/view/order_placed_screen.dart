import 'package:flutter/material.dart';

import '../../../../config/router/app_router_key.dart';
import '../../../../config/theme/app_theme.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/format.dart';
import '../../../../core/funcations/router_handler.dart';
import '../../../../core/funcations/translation.dart';

class OrderPlacedScreen extends StatelessWidget {
  const OrderPlacedScreen({super.key, this.orderId});
  final String? orderId;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Center(
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: .6, end: 1),
                    duration: const Duration(milliseconds: 420),
                    curve: Curves.easeOutBack,
                    builder: (_, s, child) => Transform.scale(scale: s, child: child),
                    child: Container(
                      width: 104,
                      height: 104,
                      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: p.accent, width: 1.5)),
                      child: Icon(AppIcons.check, size: 48, color: p.text),
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                Text(AppStrings.orderPlaced.trans, style: displayStyle(context, 30), textAlign: TextAlign.center),
                const SizedBox(height: 10),
                if (orderId != null)
                  Text(orderNumber(orderId!), textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: p.accentText)),
                const SizedBox(height: 10),
                Text(AppStrings.orderPlacedBody.trans, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: p.muted)),
                const SizedBox(height: 40),
                AppButton(text: AppStrings.trackOrder.trans, onTap: () => RouterHandler.navigate(context, AppRouterKeys.orders, routerType: RouterType.goName)),
                const SizedBox(height: 10),
                AppButton(
                  outlined: true,
                  text: AppStrings.keepShopping.trans,
                  onTap: () => RouterHandler.navigate(context, AppRouterKeys.mainLayout, routerType: RouterType.goName),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
