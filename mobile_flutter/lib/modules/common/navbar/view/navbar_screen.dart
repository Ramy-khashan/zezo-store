import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/glass.dart';
import '../../../../core/funcations/responsive.dart';
import '../../../pages/account/view/account_screen.dart';
import '../../../pages/cart/view/cart_screen.dart';
import '../../../pages/home/view/home_screen.dart';
import '../../../pages/saved/view/saved_screen.dart';
import '../../../pages/shop/view/shop_screen.dart';
import '../controller/navbar_bloc.dart';
import 'widget/glass_nav_rail.dart';
import 'widget/glass_tab_bar.dart';

/// Five tabs. Bottom glass bar on phones in portrait, side rail on tablets and in landscape.
/// Content scrolls under the glass so the blur has something to show.
class NavbarScreen extends StatelessWidget {
  const NavbarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final rail = context.useNavRail;
    return BlocBuilder<NavbarBloc, NavbarState>(
      builder: (context, state) {
        final pages = IndexedStack(
          index: state.index,
          children: const [HomeScreen(), ShopScreen(), SavedScreen(), CartScreen(), AccountScreen()],
        );
        return AppBackground(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            extendBody: true,
            body: rail ? Row(children: [const GlassNavRail(), Expanded(child: pages)]) : pages,
            bottomNavigationBar: rail ? null : const GlassTabBar(),
          ),
        );
      },
    );
  }
}
