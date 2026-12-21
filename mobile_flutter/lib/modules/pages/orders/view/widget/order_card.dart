import 'package:flutter/material.dart';

import '../../../../../core/components/net_image.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/format.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../../core/repository/models/order_models.dart';
import 'order_details_sheet.dart';
import 'status_pill.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({super.key, required this.order});
  final Order order;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final t = Theme.of(context).textTheme;
    return Material(
      color: p.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.image), side: BorderSide(color: p.border)),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.image),
        onTap: () => showModalBottomSheet(context: context, isScrollControlled: true, useSafeArea: true, builder: (_) => OrderDetailsSheet(order: order)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(orderNumber(order.id), style: t.titleSmall),
                  const SizedBox(height: 2),
                  Text(shortDate(context, order.createdAt), style: t.bodySmall),
                ]),
              ),
              StatusPill(order.status),
            ]),
            const SizedBox(height: 14),
            Row(children: [
              for (final it in order.items.take(4))
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: SizedBox(width: 48, height: 60, child: NetImage(it.image, radius: 10, iconSize: 18)),
                ),
              const Spacer(),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(AppStrings.itemsCount.transNamed({'count': '${order.itemCount}'}), style: t.bodySmall),
                Text(money(order.total), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
              ]),
            ]),
          ]),
        ),
      ),
    );
  }
}
