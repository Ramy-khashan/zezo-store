import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/app_controller/app_controller_bloc.dart';
import '../../../../config/router/app_router_key.dart';
import '../../../../config/theme/app_theme.dart';
import '../../../../core/components/content_frame.dart';
import '../../../../core/components/glass.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/router_handler.dart';
import '../../../../core/funcations/translation.dart';
import '../../../common/navbar/controller/navbar_bloc.dart';
import '../../cart/controller/cart_bloc.dart';
import '../controller/account_bloc.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    final ok = await showAdaptiveDialog<bool>(
      context: context,
      builder: (c) => AlertDialog.adaptive(
        title: Text(AppStrings.logOutQ.trans),
        content: Text(AppStrings.logOutBody.trans),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(AppStrings.stay.trans)),
          TextButton(
            onPressed: () => Navigator.pop(c, true),
            style: TextButton.styleFrom(foregroundColor: c.palette.sale),
            child: Text(AppStrings.logOut.trans),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    context.read<CartBloc>().add(const CartCleared());
    context.read<NavbarBloc>().add(const NavbarTabSelected(NavbarTabs.home));
    context.read<AppControllerBloc>().add(const AppSignedOut());
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final themeMode = context.select<AppControllerBloc, ThemeMode>((b) => b.state.themeMode);
    final ar = isArabic(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: GlassAppBar(title: AppStrings.account.trans, automaticallyImplyLeading: false),
      body: BlocBuilder<AccountBloc, AccountState>(builder: (context, state) {
        final me = state.profile;
        return ContentFrame(
          maxWidth: 640,
          child: ListView(
            padding: glassListPadding(context),
            children: [
              Row(children: [
                Container(
                  width: 64,
                  height: 64,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: p.sand, border: Border.all(color: p.accent)),
                  child: Text(me?.initials ?? '', style: displayStyle(context, 24, color: p.accentText)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(me?.fullName ?? '…', style: displayStyle(context, 22)),
                    const SizedBox(height: 2),
                    Text(me?.email ?? '', style: Theme.of(context).textTheme.bodySmall),
                  ]),
                ),
              ]),
              const SizedBox(height: 28),
              _Group(children: [
                _Tile(icon: AppIcons.orders, title: AppStrings.myOrders.trans, onTap: () => RouterHandler.navigate(context, AppRouterKeys.orders)),
                _Tile(icon: AppIcons.saved, title: AppStrings.navSaved.trans, onTap: () => context.read<NavbarBloc>().add(const NavbarTabSelected(NavbarTabs.saved))),
                _Tile(icon: AppIcons.chat, title: AppStrings.chatWithUs.trans, onTap: () => RouterHandler.navigate(context, AppRouterKeys.support)),
              ]),
              const SizedBox(height: 16),
              _Group(children: [
                _SettingRow(
                  icon: AppIcons.language,
                  title: AppStrings.language.trans,
                  control: SegmentedButton<bool>(
                    showSelectedIcon: false,
                    segments: const [ButtonSegment(value: true, label: Text('العربية')), ButtonSegment(value: false, label: Text('English'))],
                    selected: {ar},
                    onSelectionChanged: (s) => changeLanguage(context, s.first ? 'ar' : 'en'),
                  ),
                ),
                _SettingRow(
                  icon: AppIcons.theme,
                  title: AppStrings.appearance.trans,
                  control: SegmentedButton<ThemeMode>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(value: ThemeMode.system, label: Text(AppStrings.themeSystem.trans)),
                      ButtonSegment(value: ThemeMode.light, label: Text(AppStrings.themeLight.trans)),
                      ButtonSegment(value: ThemeMode.dark, label: Text(AppStrings.themeDark.trans)),
                    ],
                    selected: {themeMode},
                    onSelectionChanged: (s) => context.read<AppControllerBloc>().add(AppThemeModeChanged(s.first)),
                  ),
                ),
              ]),
              const SizedBox(height: 16),
              _Group(children: [_Tile(icon: AppIcons.signOut, title: AppStrings.logOut.trans, color: p.sale, chevron: false, onTap: () => _logout(context))]),
            ],
          ),
        );
      }),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Glass(
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: Column(children: [
          for (var i = 0; i < children.length; i++) ...[if (i > 0) const Divider(indent: 54), children[i]],
        ]),
      );
}

class _Tile extends StatelessWidget {
  const _Tile({required this.icon, required this.title, required this.onTap, this.color, this.chevron = true});
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? color;
  final bool chevron;

  @override
  Widget build(BuildContext context) => ListTile(
        leading: Icon(icon, color: color ?? context.palette.accent),
        title: Text(title, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: color ?? context.palette.text)),
        trailing: chevron ? Icon(AppIcons.chevron, size: 18, color: context.palette.muted) : null,
        onTap: onTap,
      );
}

/// Label on top of its control on narrow screens, side by side when there's room.
class _SettingRow extends StatelessWidget {
  const _SettingRow({required this.icon, required this.title, required this.control});
  final IconData icon;
  final String title;
  final Widget control;

  @override
  Widget build(BuildContext context) {
    final label = Row(children: [
      Icon(icon, color: context.palette.accent),
      const SizedBox(width: 14),
      Flexible(child: Text(title, style: Theme.of(context).textTheme.bodyLarge)),
    ]);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: LayoutBuilder(
        builder: (context, c) => c.maxWidth >= 480
            ? Row(children: [Expanded(child: label), control])
            : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [label, const SizedBox(height: 10), control]),
      ),
    );
  }
}
