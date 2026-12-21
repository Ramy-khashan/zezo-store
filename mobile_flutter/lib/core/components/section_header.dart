import 'package:flutter/material.dart';

import '../../config/theme/app_theme.dart';

/// Section title with an optional action on the trailing side.
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.action, this.onAction, this.padding});
  final String title;
  final String? action;
  final VoidCallback? onAction;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsetsDirectional.fromSTEB(20, 28, 8, 12),
      child: Row(children: [
        Expanded(child: Text(title, style: displayStyle(context, 22))),
        if (action != null) TextButton(onPressed: onAction, child: Text(action!)),
      ]),
    );
  }
}
