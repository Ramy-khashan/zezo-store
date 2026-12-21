import 'package:flutter/widgets.dart';

/// Tiny translation helper: tr(context, 'English', 'عربي').
/// Move to ARB files (flutter gen-l10n) when the copy grows.
String tr(BuildContext context, String en, String ar) =>
    Localizations.localeOf(context).languageCode == 'ar' ? ar : en;
