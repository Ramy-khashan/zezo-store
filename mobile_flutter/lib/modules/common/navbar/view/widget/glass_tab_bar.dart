import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/components/glass.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../pages/cart/controller/cart_bloc.dart';
import '../../controller/navbar_bloc.dart';
import 'nav_tabs.dart';

/// Phone portrait tab bar.
/// iOS: a floating glass capsule with a sliding lens behind the selected tab.
/// Android: an edge-to-edge frosted Material 3 navigation bar.
class GlassTabBar extends StatelessWidget {
  const GlassTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    final index = context.select<NavbarBloc, int>((b) => b.state.index);
    final bagCount = context.select<CartBloc, int>((b) => b.state.count);
    void select(int i) {
      if (i != index) HapticFeedback.selectionClick();
      context.read<NavbarBloc>().add(NavbarTabSelected(i));
    }

    return isCupertino(context)
        ? _CupertinoCapsule(index: index, bagCount: bagCount, onSelect: select)
        : _MaterialGlassBar(index: index, bagCount: bagCount, onSelect: select);
  }
}

Widget _icon(int i, bool selected, int bagCount, {double size = 24}) {
  final (icon, fill, _) = navTabs[i];
  final child = Icon(selected ? fill : icon, size: size);
  return i == 3 ? Badge(isLabelVisible: bagCount > 0, label: Text('$bagCount'), child: child) : child;
}

class _CupertinoCapsule extends StatelessWidget {
  const _CupertinoCapsule({required this.index, required this.bagCount, required this.onSelect});
  final int index;
  final int bagCount;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Glass(
          borderRadius: BorderRadius.circular(34),
          shadow: true,
          child: SizedBox(
            height: 66,
            child: LayoutBuilder(builder: (context, c) {
              final w = c.maxWidth / navTabs.length;
              return Stack(children: [
                AnimatedPositionedDirectional(
                  duration: const Duration(milliseconds: 380),
                  curve: Curves.easeOutBack,
                  start: index * w + 5,
                  width: w - 10,
                  top: 6,
                  bottom: 6,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: p.text.withValues(alpha: context.isDark ? .12 : .07),
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: p.glassBorder, width: .6),
                    ),
                  ),
                ),
                Row(children: [
                  for (var i = 0; i < navTabs.length; i++)
                    Expanded(
                      child: Semantics(
                        selected: i == index,
                        button: true,
                        label: navTabs[i].$3.trans,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => onSelect(i),
                          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                            IconTheme(
                              data: IconThemeData(color: i == index ? p.text : p.muted),
                              child: _icon(i, i == index, bagCount),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              navTabs[i].$3.trans,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 10.5, fontWeight: i == index ? FontWeight.w600 : FontWeight.w500, color: i == index ? p.text : p.muted),
                            ),
                          ]),
                        ),
                      ),
                    ),
                ]),
              ]);
            }),
          ),
        ),
      ),
    );
  }
}

class _MaterialGlassBar extends StatelessWidget {
  const _MaterialGlassBar({required this.index, required this.bagCount, required this.onSelect});
  final int index;
  final int bagCount;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Glass(
      border: false,
      child: DecoratedBox(
        decoration: BoxDecoration(border: Border(top: BorderSide(color: p.border.withValues(alpha: .7), width: .6))),
        child: NavigationBar(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          height: 72,
          indicatorColor: p.sand,
          selectedIndex: index,
          onDestinationSelected: onSelect,
          labelTextStyle: WidgetStateProperty.resolveWith((s) => TextStyle(
                fontSize: 12,
                fontWeight: s.contains(WidgetState.selected) ? FontWeight.w600 : FontWeight.w500,
                color: s.contains(WidgetState.selected) ? p.text : p.muted,
              )),
          destinations: [
            for (var i = 0; i < navTabs.length; i++)
              NavigationDestination(
                icon: IconTheme(data: IconThemeData(color: p.muted), child: _icon(i, false, bagCount)),
                selectedIcon: IconTheme(data: IconThemeData(color: p.text), child: _icon(i, true, bagCount)),
                label: navTabs[i].$3.trans,
              ),
          ],
        ),
      ),
    );
  }
}
