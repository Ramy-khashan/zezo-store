import 'package:flutter/material.dart';

import '../../../../../config/theme/app_theme.dart';
import '../../../../../core/components/net_image.dart';
import '../../../../../core/components/price_tag.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_enum.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/format.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../../core/repository/models/order_models.dart';
import 'status_pill.dart';

const _flow = [OrderStatus.pending, OrderStatus.confirmed, OrderStatus.shipped, OrderStatus.delivered];

class OrderDetailsSheet extends StatelessWidget {
  const OrderDetailsSheet({super.key, required this.order});
  final Order order;

  @override
  Widget build(BuildContext context) {
    final ar = isArabic(context);
    final p = context.palette;
    final t = Theme.of(context).textTheme;
    final reached = _flow.indexOf(order.status);
    final a = order.address;
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: .75,
      maxChildSize: .95,
      builder: (_, scroll) => ListView(
        controller: scroll,
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
        children: [
          Row(children: [Expanded(child: Text(orderNumber(order.id), style: displayStyle(context, 24))), StatusPill(order.status)]),
          Text(shortDate(context, order.createdAt), style: t.bodySmall),
          const SizedBox(height: 24),
          if (order.status == OrderStatus.cancelled)
            Text(AppStrings.orderCancelled.trans, style: t.bodyMedium?.copyWith(color: p.sale))
          else
            // Order status is a real sequence, so a stepper fits.
            for (var i = 0; i < _flow.length; i++) _Step(label: statusLabel(_flow[i]), done: i <= reached, current: i == reached, last: i == _flow.length - 1),
          const SizedBox(height: 20),
          const Divider(),
          const SizedBox(height: 16),
          Text(AppStrings.items.trans, style: t.titleMedium),
          const SizedBox(height: 8),
          for (final it in order.items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(children: [
                SizedBox(width: 52, height: 64, child: NetImage(it.image, radius: 10, iconSize: 18)),
                const SizedBox(width: 12),
                Expanded(child: Text('${it.name(ar) ?? AppStrings.product.trans}  ×${it.quantity}', maxLines: 2, overflow: TextOverflow.ellipsis)),
                Text(money(it.total), style: const TextStyle(fontWeight: FontWeight.w600)),
              ]),
            ),
          const SizedBox(height: 12),
          SummaryRow(label: AppStrings.subtotal.trans, value: money(order.subtotal)),
          SummaryRow(label: AppStrings.delivery.trans, value: order.shippingFee == 0 ? AppStrings.free.trans : money(order.shippingFee)),
          if (order.discount > 0) SummaryRow(label: '${AppStrings.discount.trans} ${order.couponCode ?? ''}', value: '− ${money(order.discount)}'),
          SummaryRow(label: AppStrings.total.trans, value: money(order.total), strong: true),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 16),
          Row(children: [Icon(AppIcons.pin, size: 20, color: p.accent), const SizedBox(width: 8), Text(AppStrings.deliveringTo.trans, style: t.titleMedium)]),
          const SizedBox(height: 6),
          Text(
            [a['name'], a['street'], a['city'], a['phone']].where((e) => e != null && '$e'.isNotEmpty).join('\n'),
            style: t.bodyMedium?.copyWith(color: p.muted),
          ),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.label, required this.done, required this.current, required this.last});
  final String label;
  final bool done, current, last;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return IntrinsicHeight(
      child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Column(children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: done ? p.text : p.surface,
              border: Border.all(color: done ? p.text : p.border, width: 1.5),
            ),
            child: done ? Icon(AppIcons.check, size: 13, color: p.surface) : null,
          ),
          if (!last) Expanded(child: Container(width: 1.5, color: done ? p.text : p.border)),
        ]),
        const SizedBox(width: 14),
        Padding(
          padding: const EdgeInsets.only(bottom: 22),
          child: Text(label, style: TextStyle(fontWeight: current ? FontWeight.w700 : FontWeight.w500, color: done ? p.text : p.muted)),
        ),
      ]),
    );
  }
}
