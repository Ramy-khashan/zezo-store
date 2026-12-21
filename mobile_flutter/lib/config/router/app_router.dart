import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_enum.dart';
import '../../core/funcations/service_locator.dart';
import '../../modules/auth/sign_in/controller/sign_in_bloc.dart';
import '../../modules/auth/sign_in/view/sign_in_screen.dart';
import '../../modules/auth/sign_up/controller/sign_up_bloc.dart';
import '../../modules/auth/sign_up/view/sign_up_screen.dart';
import '../../modules/common/navbar/controller/navbar_bloc.dart';
import '../../modules/common/navbar/view/navbar_screen.dart';
import '../../modules/pages/account/controller/account_bloc.dart';
import '../../modules/pages/cart/controller/cart_bloc.dart';
import '../../modules/pages/category_products/controller/category_products_bloc.dart';
import '../../modules/pages/category_products/view/category_products_screen.dart';
import '../../modules/pages/checkout/controller/checkout_bloc.dart';
import '../../modules/pages/checkout/view/checkout_screen.dart';
import '../../modules/pages/checkout/view/order_placed_screen.dart';
import '../../modules/pages/home/controller/home_bloc.dart';
import '../../modules/pages/orders/controller/orders_bloc.dart';
import '../../modules/pages/orders/view/orders_screen.dart';
import '../../modules/pages/product_details/controller/product_details_bloc.dart';
import '../../modules/pages/product_details/view/product_details_screen.dart';
import '../../modules/pages/saved/controller/favorites_bloc.dart';
import '../../modules/pages/search/controller/search_bloc.dart';
import '../../modules/pages/search/view/search_screen.dart';
import '../../modules/pages/shop/controller/shop_bloc.dart';
import '../../modules/pages/support_chat/controller/support_chat_bloc.dart';
import '../../modules/pages/support_chat/view/support_chat_screen.dart';
import '../../zezo_app.dart';
import '../app_controller/app_controller_bloc.dart';
import 'app_router_key.dart';

final GoRouter appRouter = GoRouter(
  navigatorKey: ZezoApp.navigatorKey,
  initialLocation: AppRouterKeys.mainLayout,
  refreshListenable: _AuthRefresh(sl<AppControllerBloc>().stream),
  redirect: _redirect,
  routes: <RouteBase>[
    getRouteInstance(AppRouterKeys.login, (state) => BlocProvider(create: (_) => SignInBloc(sl(), sl()), child: const SignInScreen())),
    getRouteInstance(AppRouterKeys.register, (state) => BlocProvider(create: (_) => SignUpBloc(sl(), sl()), child: const SignUpScreen())),
    ShellRoute(
      // Bag, saved and the tab bar live as long as the signed-in session.
      builder: (context, state, child) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => NavbarBloc()),
          BlocProvider(create: (_) => CartBloc()),
          BlocProvider(create: (_) => FavoritesBloc(sl())),
          BlocProvider(create: (_) => HomeBloc(sl())..add(const HomeStarted())),
          BlocProvider(create: (_) => ShopBloc(sl())..add(const ShopStarted())),
          BlocProvider(create: (_) => AccountBloc(sl())..add(const AccountStarted())),
        ],
        child: child,
      ),
      routes: [
        getRouteInstance(AppRouterKeys.mainLayout, (state) => const NavbarScreen()),
        getRouteInstance(AppRouterKeys.search, (state) => BlocProvider(create: (_) => SearchBloc(sl()), child: const SearchScreen())),
        getRouteInstance(
          AppRouterKeys.category,
          (state) => BlocProvider(
            create: (_) => CategoryProductsBloc(sl(), state.uri.queryParameters['id'] ?? '')..add(const CategoryProductsStarted()),
            child: const CategoryProductsScreen(),
          ),
        ),
        getRouteInstance(
          AppRouterKeys.product,
          (state) => BlocProvider(
            create: (_) => ProductDetailsBloc(sl(), state.uri.queryParameters['id'] ?? '')..add(const ProductDetailsStarted()),
            child: const ProductDetailsScreen(),
          ),
        ),
        getRouteInstance(
          AppRouterKeys.checkout,
          (state) => BlocProvider(create: (_) => CheckoutBloc(sl(), sl())..add(const CheckoutStarted()), child: const CheckoutScreen()),
        ),
        getRouteInstance(AppRouterKeys.orderPlaced, (state) => OrderPlacedScreen(orderId: state.uri.queryParameters['id'])),
        getRouteInstance(
          AppRouterKeys.orders,
          (state) => BlocProvider(create: (_) => OrdersBloc(sl())..add(const OrdersStarted()), child: const OrdersScreen()),
        ),
        getRouteInstance(
          AppRouterKeys.support,
          (state) => BlocProvider(create: (_) => SupportChatBloc(sl(), sl())..add(const SupportChatStarted()), child: const SupportChatScreen()),
        ),
      ],
    ),
  ],
);

String? _redirect(BuildContext context, GoRouterState state) {
  final isGuestRoute = AppRouterKeys.guestRoutes.contains(state.matchedLocation);
  switch (sl<AppControllerBloc>().state.authStatus) {
    case AuthStatus.unauthenticated:
      return isGuestRoute ? null : AppRouterKeys.login;
    case AuthStatus.authenticated:
      return isGuestRoute ? AppRouterKeys.mainLayout : null;
  }
}

GoRoute getRouteInstance(String path, Widget Function(GoRouterState state) screen) => GoRoute(
      path: path.contains('/') ? path : '/$path',
      name: path,
      builder: (BuildContext context, GoRouterState state) => screen(state),
    );

class _AuthRefresh extends ChangeNotifier {
  _AuthRefresh(Stream<AppControllerState> stream) {
    _sub = stream.map((s) => s.authStatus).distinct().listen((_) => notifyListeners());
  }

  late final StreamSubscription<AuthStatus> _sub;

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}
