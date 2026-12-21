import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../constants/app_strings.dart';
import 'translation.dart';

final _money = NumberFormat('#,##0');

/// "2,090 EGP" / "2,090 ج.م". Western digits in both languages.
String money(num value) => '${_money.format(value)} ${AppStrings.currency.trans}';

/// "21 Dec 2026" in the current language, with Western digits to match prices.
String shortDate(BuildContext context, DateTime? date) {
  if (date == null) return '';
  final out = DateFormat.yMMMd(Localizations.localeOf(context).languageCode).format(date.toLocal());
  return westernDigits(out);
}

String westernDigits(String s) => s.replaceAllMapped(RegExp('[٠-٩]'), (m) => '${m[0]!.codeUnitAt(0) - 0x0660}');

/// "#15BBEB7B"
String orderNumber(String id) => '#${id.substring(0, 8).toUpperCase()}';
