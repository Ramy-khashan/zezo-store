import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/router/app_router_key.dart';
import '../../../../core/components/empty_hint.dart';
import '../../../../core/components/request_view.dart';
import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/responsive.dart';
import '../../../../core/funcations/router_handler.dart';
import '../../../../core/funcations/translation.dart';
import '../controller/orders_bloc.dart';
import 'widget/order_card.dart';

/// One column on phones, two on tablets and in landscape.
class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.myOrders.trans),
        leading: IconButton(
          tooltip: AppStrings.back.trans,
          icon: const Icon(AppIcons.back),
          onPressed: () => RouterHandler.canPop(context)
              ? RouterHandler.pop(context)
              : RouterHandler.navigate(context, AppRouterKeys.mainLayout, routerType: RouterType.goName),
        ),
      ),
      body: BlocBuilder<OrdersBloc, OrdersState>(
        builder: (context, state) => RequestView(
          status: state.status,
          onRetry: () => context.read<OrdersBloc>().add(const OrdersStarted()),
          child: state.orders.isEmpty
              ? EmptyHint(
                  icon: AppIcons.orders,
                  title: AppStrings.ordersEmpty.trans,
                  body: AppStrings.ordersEmptyBody.trans,
                  actionLabel: AppStrings.startShopping.trans,
                  onAction: () => RouterHandler.navigate(context, AppRouterKeys.mainLayout, routerType: RouterType.goName),
                )
              : RefreshIndicator.adaptive(
                  onRefresh: () async {
                    final bloc = context.read<OrdersBloc>()..add(const OrdersRefreshed());
                    await bloc.stream.first;
                  },
                  child: GridView.builder(
                    padding: EdgeInsets.fromLTRB(context.responsiveHorizontalPadding, 8, context.responsiveHorizontalPadding, 24),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: context.isMobilePortrait ? 1 : 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      mainAxisExtent: 150 * MediaQuery.textScalerOf(context).scale(1).clamp(1, 1.4),
                    ),
                    itemCount: state.orders.length,
                    itemBuilder: (_, i) => OrderCard(order: state.orders[i]),
                  ),
                ),
        ),
      ),
    );
  }
}
