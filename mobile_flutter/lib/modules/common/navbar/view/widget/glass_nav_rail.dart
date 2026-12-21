import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../config/theme/app_theme.dart';
import '../../../../../core/components/glass.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/funcations/responsive.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../pages/cart/controller/cart_bloc.dart';
import '../../controller/navbar_bloc.dart';
import 'nav_tabs.dart';

/// Side navigation for tablets and landscape phones.
class GlassNavRail extends StatelessWidget {
  const GlassNavRail({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final index = context.select<NavbarBloc, int>((b) => b.state.index);
    final bagCount = context.select<CartBloc, int>((b) => b.state.count);
    final compact = context.isCompactHeight;
    final ios = isCupertino(context);

    final rail = NavigationRail(
      backgroundColor: Colors.transparent,
      selectedIndex: index,
      minWidth: context.navRailWidth,
      groupAlignment: compact ? 0 : -.6,
      indicatorColor: p.sand,
      labelType: compact ? NavigationRailLabelType.none : NavigationRailLabelType.all,
      selectedLabelTextStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: p.text),
      unselectedLabelTextStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: p.muted),
      leading: compact
          ? null
          : Padding(padding: const EdgeInsets.only(top: 8, bottom: 20), child: Text('Z', style: wordmarkStyle(30, p.text))),
      onDestinationSelected: (i) {
        HapticFeedback.selectionClick();
        context.read<NavbarBloc>().add(NavbarTabSelected(i));
      },
      destinations: [
        for (var i = 0; i < navTabs.length; i++)
          NavigationRailDestination(
            icon: _railIcon(i, false, bagCount, p.muted),
            selectedIcon: _railIcon(i, true, bagCount, p.text),
            label: Text(navTabs[i].$3.trans),
          ),
      ],
    );

    return ios
        ? SafeArea(
            right: false,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 0, 12),
              child: Glass(borderRadius: BorderRadius.circular(30), shadow: true, child: rail),
            ),
          )
        : Glass(
            border: false,
            child: DecoratedBox(
              decoration: BoxDecoration(border: BorderDirectional(end: BorderSide(color: p.border.withValues(alpha: .7), width: .6))),
              child: SafeArea(right: false, child: rail),
            ),
          );
  }

  Widget _railIcon(int i, bool selected, int bagCount, Color color) {
    final (icon, fill, _) = navTabs[i];
    final child = Icon(selected ? fill : icon, color: color);
    return i == 3 ? Badge(isLabelVisible: bagCount > 0, label: Text('$bagCount'), child: child) : child;
  }
}
