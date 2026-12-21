import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../funcations/format.dart';

/// Final price, with the old price struck through when on sale.
class PriceTag extends StatelessWidget {
  const PriceTag({super.key, required this.price, this.salePrice, this.size = 15});
  final double price;
  final double? salePrice;
  final double size;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final onSale = salePrice != null && salePrice! < price;
    return Wrap(
      spacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(money(onSale ? salePrice! : price),
            style: TextStyle(fontSize: size, fontWeight: FontWeight.w700, color: onSale ? p.sale : p.text)),
        if (onSale)
          Text(money(price),
              style: TextStyle(fontSize: size * .8, color: p.muted, decoration: TextDecoration.lineThrough, decorationColor: p.muted)),
      ],
    );
  }
}

/// Label / value row used in bag, checkout and order totals.
class SummaryRow extends StatelessWidget {
  const SummaryRow({super.key, required this.label, required this.value, this.strong = false});
  final String label;
  final String value;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final t = Theme.of(context).textTheme;
    final style = strong ? t.titleMedium?.copyWith(fontSize: 17) : t.bodyMedium?.copyWith(color: p.muted);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(children: [
        Expanded(child: Text(label, style: style)),
        Text(value, style: style?.copyWith(color: p.text, fontWeight: strong ? FontWeight.w700 : FontWeight.w600)),
      ]),
    );
  }
}
