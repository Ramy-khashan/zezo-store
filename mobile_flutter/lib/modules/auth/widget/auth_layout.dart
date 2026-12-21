import 'package:flutter/material.dart';

import '../../../config/theme/app_theme.dart';
import '../../../core/components/language_button.dart';
import '../../../core/components/net_image.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/funcations/responsive.dart';

const _authPhoto = 'https://images.unsplash.com/photo-1445205170230-053b83016050?w=1400&q=80&auto=format&fit=crop';

/// Phone portrait: photo header with the brass label frame, then the form.
/// Landscape and tablets: photo panel and form side by side.
class AuthLayout extends StatelessWidget {
  const AuthLayout({super.key, required this.title, required this.subtitle, required this.children, this.photoHeight = .34});
  final String title;
  final String subtitle;
  final List<Widget> children;
  final double photoHeight;

  @override
  Widget build(BuildContext context) {
    final split = context.isLandscape || context.isTablet;
    final form = Padding(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(title, style: displayStyle(context, 28)),
        const SizedBox(height: 6),
        Text(subtitle, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: context.palette.muted)),
        const SizedBox(height: 26),
        ...children,
      ]),
    );

    if (split) {
      return Scaffold(
        body: Row(children: [
          Expanded(flex: context.isTablet ? 5 : 4, child: const _Photo(inset: 16)),
          Expanded(
            flex: 5,
            child: SafeArea(
              child: Stack(children: [
                Center(
                  child: SingleChildScrollView(
                    child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 480), child: form),
                  ),
                ),
                const PositionedDirectional(top: 8, end: 8, child: LanguageButton()),
              ]),
            ),
          ),
        ]),
      );
    }

    return Scaffold(
      body: ListView(padding: EdgeInsets.zero, children: [
        SizedBox(height: context.screenHeight * photoHeight, child: const _Photo(inset: 14, safeTop: true)),
        form,
      ]),
    );
  }
}

class _Photo extends StatelessWidget {
  const _Photo({required this.inset, this.safeTop = false});
  final double inset;
  final bool safeTop;

  @override
  Widget build(BuildContext context) {
    return Stack(fit: StackFit.expand, children: [
      const NetImage(_authPhoto, radius: 0),
      const DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0x332A1C17), Color(0xB32A1C17)]),
        ),
      ),
      SafeArea(
        bottom: false,
        top: safeTop,
        child: Padding(
          padding: EdgeInsets.all(inset),
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.brassLight.withValues(alpha: .85)),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Center(child: Text('Zezo', style: wordmarkStyle(52, Colors.white))),
          ),
        ),
      ),
      if (safeTop) const SafeArea(child: Align(alignment: AlignmentDirectional.topEnd, child: Padding(padding: EdgeInsets.all(20), child: LanguageButton(onPhoto: true)))),
    ]);
  }
}

/// Inline error under the form, in the interface's voice.
class FormError extends StatelessWidget {
  const FormError(this.message, {super.key});
  final String message;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      margin: const EdgeInsets.only(top: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: p.sale.withValues(alpha: .1), borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        Icon(Icons.error_outline, color: p.sale, size: 20),
        const SizedBox(width: 10),
        Expanded(child: Text(message, style: TextStyle(color: p.sale))),
      ]),
    );
  }
}
