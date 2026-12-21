import 'package:flutter/material.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_enum.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/translation.dart';

String statusLabel(OrderStatus s) => switch (s) {
      OrderStatus.pending => AppStrings.statusPending,
      OrderStatus.confirmed => AppStrings.statusConfirmed,
      OrderStatus.shipped => AppStrings.statusShipped,
      OrderStatus.delivered => AppStrings.statusDelivered,
      OrderStatus.cancelled => AppStrings.statusCancelled,
    }.trans;

class StatusPill extends StatelessWidget {
  const StatusPill(this.status, {super.key});
  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final fg = switch (status) {
      OrderStatus.delivered => p.success,
      OrderStatus.cancelled => p.sale,
      OrderStatus.shipped => p.accentText,
      _ => p.muted,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: fg.withValues(alpha: .12), borderRadius: BorderRadius.circular(AppRadius.pill)),
      child: Text(statusLabel(status), style: TextStyle(color: fg, fontSize: 12.5, fontWeight: FontWeight.w600)),
    );
  }
}
