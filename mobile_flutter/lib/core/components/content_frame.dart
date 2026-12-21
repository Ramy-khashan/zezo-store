import 'package:flutter/material.dart';

import '../funcations/responsive.dart';

/// Centers content and caps its width on tablets and landscape phones.
class ContentFrame extends StatelessWidget {
  const ContentFrame({super.key, required this.child, this.maxWidth});
  final Widget child;
  final double? maxWidth;

  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(constraints: BoxConstraints(maxWidth: maxWidth ?? context.contentMaxWidth), child: child),
      );
}

/// Padding for a scroll view under a glass app bar and above the glass tab bar.
EdgeInsets glassListPadding(BuildContext context, {double horizontal = 16, double top = 8, double bottom = 24}) {
  final insets = MediaQuery.paddingOf(context);
  return EdgeInsets.fromLTRB(horizontal, insets.top + top, horizontal, insets.bottom + bottom);
}
