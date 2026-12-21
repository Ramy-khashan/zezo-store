import 'package:flutter/material.dart';

/// Brand colors that don't change between light and dark.
class AppColors {
  static const oud = Color(0xFF2A1C17);
  static const brass = Color(0xFFB08433);
  static const brassLight = Color(0xFFE9C987);
  static const sale = Color(0xFFB3261E);
  static const success = Color(0xFF2E6B47);
}

/// Colors that change with the theme. Read with `context.palette`.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.text,
    required this.muted,
    required this.border,
    required this.accent,
    required this.accentText,
    required this.sand,
    required this.field,
    required this.glass,
    required this.glassBorder,
    required this.sale,
    required this.success,
  });

  final Color background;
  final Color surface;
  final Color text;
  final Color muted;
  final Color border;

  /// Brass: icons, hairlines, progress.
  final Color accent;

  /// Brass dark enough to be readable as text.
  final Color accentText;

  /// Well behind product photos and skeletons.
  final Color sand;

  /// Input and search field fill.
  final Color field;

  /// Glass fill and edge highlight (iOS-style translucent bars).
  final Color glass;
  final Color glassBorder;
  final Color sale;
  final Color success;

  static const light = AppPalette(
    background: Color(0xFFFBF9F6),
    surface: Color(0xFFFFFFFF),
    text: AppColors.oud,
    muted: Color(0xFF5C4A42),
    border: Color(0xFFE4DDD3),
    accent: AppColors.brass,
    accentText: Color(0xFF8A5F14),
    sand: Color(0xFFEFE9E1),
    field: Color(0xFFF6F2ED),
    glass: Color(0xB8FFFFFF),
    glassBorder: Color(0x99FFFFFF),
    sale: AppColors.sale,
    success: AppColors.success,
  );

  static const dark = AppPalette(
    background: Color(0xFF14100E),
    surface: Color(0xFF1E1815),
    text: Color(0xFFF3ECE4),
    muted: Color(0xFFB9AA9E),
    border: Color(0xFF3A2F2A),
    accent: Color(0xFFD4A85A),
    accentText: Color(0xFFE2BC74),
    sand: Color(0xFF2A211D),
    field: Color(0xFF241D1A),
    glass: Color(0x9E1E1815),
    glassBorder: Color(0x26FFFFFF),
    sale: Color(0xFFF2867C),
    success: Color(0xFF7CC59A),
  );

  @override
  AppPalette copyWith({Color? background, Color? surface, Color? text, Color? muted, Color? border, Color? accent}) => AppPalette(
        background: background ?? this.background,
        surface: surface ?? this.surface,
        text: text ?? this.text,
        muted: muted ?? this.muted,
        border: border ?? this.border,
        accent: accent ?? this.accent,
        accentText: accentText,
        sand: sand,
        field: field,
        glass: glass,
        glassBorder: glassBorder,
        sale: sale,
        success: success,
      );

  @override
  AppPalette lerp(AppPalette? other, double t) {
    if (other == null) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppPalette(
      background: l(background, other.background),
      surface: l(surface, other.surface),
      text: l(text, other.text),
      muted: l(muted, other.muted),
      border: l(border, other.border),
      accent: l(accent, other.accent),
      accentText: l(accentText, other.accentText),
      sand: l(sand, other.sand),
      field: l(field, other.field),
      glass: l(glass, other.glass),
      glassBorder: l(glassBorder, other.glassBorder),
      sale: l(sale, other.sale),
      success: l(success, other.success),
    );
  }
}

extension AppPaletteX on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>()!;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}

class AppRadius {
  static const image = 18.0;
  static const control = 14.0;
  static const card = 22.0;
  static const pill = 100.0;
}
