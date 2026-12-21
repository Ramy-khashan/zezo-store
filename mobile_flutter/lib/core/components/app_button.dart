import 'package:flutter/material.dart';

/// Primary action. Shows a spinner while [isLoading] and is disabled when [onTap] is null.
class AppButton extends StatelessWidget {
  const AppButton({super.key, required this.text, required this.onTap, this.isLoading = false, this.outlined = false, this.icon});

  final String text;
  final VoidCallback? onTap;
  final bool isLoading;
  final bool outlined;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final onPressed = isLoading ? null : onTap;
    final scheme = Theme.of(context).colorScheme;
    final label = isLoading
        ? SizedBox.square(dimension: 22, child: CircularProgressIndicator(strokeWidth: 2.2, color: outlined ? scheme.primary : scheme.onPrimary))
        : Row(mainAxisSize: MainAxisSize.min, children: [
            if (icon != null) ...[Icon(icon, size: 20), const SizedBox(width: 8)],
            Flexible(child: Text(text, overflow: TextOverflow.ellipsis)),
          ]);
    return outlined ? OutlinedButton(onPressed: onPressed, child: label) : FilledButton(onPressed: onPressed, child: label);
  }
}
