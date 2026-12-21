import 'dart:ui';

import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

/// iOS and macOS get the translucent "liquid glass" treatment; Android gets Material 3.
bool isCupertino(BuildContext context) {
  final p = Theme.of(context).platform;
  return p == TargetPlatform.iOS || p == TargetPlatform.macOS;
}

/// Frosted, translucent surface: blur + tinted fill + a light top edge.
class Glass extends StatelessWidget {
  const Glass({
    super.key,
    required this.child,
    this.borderRadius = BorderRadius.zero,
    this.padding,
    this.blur,
    this.tint,
    this.border = true,
    this.shadow = false,
  });

  final Widget child;
  final BorderRadius borderRadius;
  final EdgeInsetsGeometry? padding;
  final double? blur;
  final Color? tint;
  final bool border;
  final bool shadow;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final sigma = blur ?? (isCupertino(context) ? 30.0 : 20.0);
    Widget glass = ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: tint ?? p.glass,
            borderRadius: borderRadius,
            border: border ? Border.all(color: p.glassBorder, width: .8) : null,
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.white.withValues(alpha: context.isDark ? .06 : .22), Colors.white.withValues(alpha: 0)],
            ),
          ),
          child: padding == null ? child : Padding(padding: padding!, child: child),
        ),
      ),
    );
    if (shadow) {
      glass = DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: context.isDark ? .45 : .10), blurRadius: 30, offset: const Offset(0, 12)),
          ],
        ),
        child: glass,
      );
    }
    return glass;
  }
}

/// App bar with a frosted background, so content scrolls under it.
/// Use with `Scaffold(extendBodyBehindAppBar: true)` and pad lists by `MediaQuery.paddingOf(context).top`.
class GlassAppBar extends StatelessWidget implements PreferredSizeWidget {
  const GlassAppBar({super.key, this.title, this.titleWidget, this.actions, this.leading, this.automaticallyImplyLeading = true, this.bottom});

  final String? title;
  final Widget? titleWidget;
  final List<Widget>? actions;
  final Widget? leading;
  final bool automaticallyImplyLeading;
  final PreferredSizeWidget? bottom;

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: titleWidget ?? (title == null ? null : Text(title!)),
      actions: actions == null ? null : [...actions!, const SizedBox(width: 4)],
      leading: leading,
      automaticallyImplyLeading: automaticallyImplyLeading,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      bottom: bottom,
      flexibleSpace: Glass(border: false, child: const SizedBox.expand()),
      shape: Border(bottom: BorderSide(color: context.palette.border.withValues(alpha: .6), width: .5)),
    );
  }
}

/// Soft brass and sand glows behind the tabs, so the glass bars have something to refract.
class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return DecoratedBox(
      decoration: BoxDecoration(color: p.background),
      child: Stack(children: [
        Positioned(
          top: -120,
          right: -80,
          child: _Glow(color: p.accent.withValues(alpha: context.isDark ? .16 : .12), size: 320),
        ),
        Positioned(
          bottom: -140,
          left: -100,
          child: _Glow(color: p.sand.withValues(alpha: context.isDark ? .55 : .9), size: 360),
        ),
        Positioned.fill(child: child),
      ]),
    );
  }
}

class _Glow extends StatelessWidget {
  const _Glow({required this.color, required this.size});
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => IgnorePointer(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)])),
        ),
      );
}

/// Round frosted button for use over photos (back, favorite).
class GlassIconButton extends StatelessWidget {
  const GlassIconButton({super.key, required this.icon, required this.onPressed, required this.tooltip, this.color});
  final IconData icon;
  final VoidCallback onPressed;
  final String tooltip;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Glass(
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: IconButton(
        icon: Icon(icon, color: color ?? context.palette.text, size: 22),
        tooltip: tooltip,
        onPressed: onPressed,
        constraints: const BoxConstraints.tightFor(width: 44, height: 44),
      ),
    );
  }
}
