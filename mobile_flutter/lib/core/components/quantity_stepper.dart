import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/app_strings.dart';
import '../funcations/translation.dart';

/// − 2 + quantity control with 44pt touch targets.
class QuantityStepper extends StatelessWidget {
  const QuantityStepper({super.key, required this.value, required this.onChanged, this.max, this.compact = false, this.canRemove = true});
  final int value;
  final ValueChanged<int> onChanged;
  final int? max;
  final bool compact;

  /// When true, going below 1 removes the item (shows a bin icon at 1).
  final bool canRemove;

  @override
  Widget build(BuildContext context) {
    final h = compact ? 40.0 : 50.0;
    return Container(
      height: h,
      decoration: BoxDecoration(border: Border.all(color: context.palette.border), borderRadius: BorderRadius.circular(AppRadius.pill)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        IconButton(
          tooltip: AppStrings.decrease.trans,
          iconSize: 18,
          constraints: BoxConstraints.tightFor(width: h + 4, height: h),
          icon: Icon(value <= 1 && canRemove ? AppIcons.trash : AppIcons.minus),
          onPressed: value <= 1 && !canRemove ? null : () => onChanged(value - 1),
        ),
        SizedBox(width: 24, child: Text('$value', textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15))),
        IconButton(
          tooltip: AppStrings.increase.trans,
          iconSize: 18,
          constraints: BoxConstraints.tightFor(width: h + 4, height: h),
          icon: const Icon(AppIcons.plus),
          onPressed: max != null && value >= max! ? null : () => onChanged(value + 1),
        ),
      ]),
    );
  }
}
