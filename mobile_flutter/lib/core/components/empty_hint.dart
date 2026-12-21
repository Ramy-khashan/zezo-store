import 'package:flutter/material.dart';

import '../../config/theme/app_theme.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/app_strings.dart';
import '../funcations/translation.dart';
import 'app_button.dart';

/// Empty or error screen that tells the person what to do next.
class EmptyHint extends StatelessWidget {
  const EmptyHint({super.key, required this.icon, required this.title, this.body, this.actionLabel, this.onAction});
  final IconData icon;
  final String title;
  final String? body;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(color: p.sand, shape: BoxShape.circle),
              child: Icon(icon, size: 38, color: p.accent),
            ),
            const SizedBox(height: 20),
            Text(title, textAlign: TextAlign.center, style: displayStyle(context, 22)),
            if (body != null) ...[
              const SizedBox(height: 8),
              Text(body!, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: p.muted)),
            ],
            if (actionLabel != null) ...[
              const SizedBox(height: 24),
              SizedBox(width: 240, child: AppButton(text: actionLabel!, onTap: onAction)),
            ],
          ]),
        ),
      ),
    );
  }
}

/// Standard "could not load" state with a retry button.
class LoadError extends StatelessWidget {
  const LoadError({super.key, required this.onRetry, this.message});
  final VoidCallback onRetry;
  final String? message;

  @override
  Widget build(BuildContext context) => EmptyHint(
        icon: AppIcons.offline,
        title: AppStrings.errGeneric.trans,
        body: (message ?? AppStrings.errGenericBody).trans,
        actionLabel: AppStrings.retry.trans,
        onAction: onRetry,
      );
}
