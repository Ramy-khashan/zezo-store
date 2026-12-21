import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/app_colors.dart';

/// Display face: Marcellus (engraved roman) for English, Reem Kufi for Arabic.
TextStyle displayStyle(BuildContext context, double size, {Color? color, FontWeight? weight}) {
  final ar = Localizations.localeOf(context).languageCode == 'ar';
  final c = color ?? context.palette.text;
  return ar
      ? GoogleFonts.reemKufi(fontSize: size * .92, color: c, fontWeight: weight ?? FontWeight.w500, height: 1.35)
      : GoogleFonts.marcellus(fontSize: size, color: c, fontWeight: weight ?? FontWeight.w400, height: 1.2);
}

/// The brand wordmark is always Latin.
TextStyle wordmarkStyle(double size, Color color) => GoogleFonts.marcellus(fontSize: size, color: color, letterSpacing: size / 18);

ThemeData appTheme(Brightness brightness, Locale locale) {
  final isDark = brightness == Brightness.dark;
  final ar = locale.languageCode == 'ar';
  final p = isDark ? AppPalette.dark : AppPalette.light;

  final scheme = ColorScheme.fromSeed(seedColor: AppColors.oud, brightness: brightness).copyWith(
    primary: isDark ? p.text : AppColors.oud,
    onPrimary: isDark ? AppColors.oud : Colors.white,
    secondary: p.accent,
    onSecondary: isDark ? AppColors.oud : Colors.white,
    surface: p.surface,
    onSurface: p.text,
    onSurfaceVariant: p.muted,
    outline: p.border,
    outlineVariant: p.border,
    error: p.sale,
    surfaceContainerLowest: p.surface,
    surfaceContainerLow: p.field,
    surfaceContainer: p.sand,
    surfaceContainerHigh: p.sand,
    surfaceContainerHighest: p.sand,
  );

  final body = GoogleFonts.ibmPlexSansArabicTextTheme(ThemeData(brightness: brightness).textTheme).apply(bodyColor: p.text, displayColor: p.text);
  TextStyle display(double size) => ar
      ? GoogleFonts.reemKufi(fontSize: size * .92, fontWeight: FontWeight.w500, color: p.text, height: 1.35)
      : GoogleFonts.marcellus(fontSize: size, color: p.text, height: 1.2);

  final text = body.copyWith(
    displaySmall: display(34),
    headlineMedium: display(28),
    headlineSmall: display(24),
    titleLarge: display(21),
    titleMedium: body.titleMedium?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
    titleSmall: body.titleSmall?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
    bodyLarge: body.bodyLarge?.copyWith(fontSize: 16, height: 1.6),
    bodyMedium: body.bodyMedium?.copyWith(fontSize: 14, height: 1.55),
    bodySmall: body.bodySmall?.copyWith(fontSize: 12.5, color: p.muted, height: 1.45),
    labelLarge: body.labelLarge?.copyWith(fontSize: 15, fontWeight: FontWeight.w600),
  );

  final controlShape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.control));
  OutlineInputBorder outline(Color c, [double w = 1]) =>
      OutlineInputBorder(borderRadius: BorderRadius.circular(AppRadius.control), borderSide: BorderSide(color: c, width: w));

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    extensions: [p],
    scaffoldBackgroundColor: p.background,
    textTheme: text,
    // iOS: native swipe-back slide. Android: predictive back.
    pageTransitionsTheme: const PageTransitionsTheme(builders: {
      TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
    }),
    cupertinoOverrideTheme: CupertinoThemeData(primaryColor: p.accent, brightness: brightness),
    dividerTheme: DividerThemeData(color: p.border, thickness: 1, space: 1),
    appBarTheme: AppBarTheme(
      backgroundColor: p.background,
      surfaceTintColor: Colors.transparent,
      foregroundColor: p.text,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: display(20),
      systemOverlayStyle: isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
    ),
    iconTheme: IconThemeData(color: p.text, size: 24),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: p.field,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      labelStyle: TextStyle(color: p.muted),
      hintStyle: TextStyle(color: p.muted),
      prefixIconColor: p.muted,
      suffixIconColor: p.muted,
      border: outline(p.border),
      enabledBorder: outline(p.border),
      focusedBorder: outline(p.text, 1.4),
      errorBorder: outline(p.sale),
      focusedErrorBorder: outline(p.sale, 1.4),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        disabledBackgroundColor: p.border,
        minimumSize: const Size.fromHeight(54),
        shape: controlShape,
        textStyle: text.labelLarge,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: p.text,
        minimumSize: const Size.fromHeight(54),
        side: BorderSide(color: p.text),
        shape: controlShape,
        textStyle: text.labelLarge,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: p.accentText, textStyle: text.labelLarge?.copyWith(fontSize: 14)),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: isDark ? p.surface : AppColors.oud,
      contentTextStyle: text.bodyMedium?.copyWith(color: isDark ? p.text : Colors.white),
      actionTextColor: AppColors.brassLight,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.control)),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: p.surface,
      modalBackgroundColor: p.surface,
      surfaceTintColor: Colors.transparent,
      showDragHandle: true,
      dragHandleColor: p.border,
      constraints: const BoxConstraints(maxWidth: 640),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    ),
    dialogTheme: DialogThemeData(backgroundColor: p.surface, surfaceTintColor: Colors.transparent),
    chipTheme: ChipThemeData(
      backgroundColor: p.surface,
      selectedColor: scheme.primary,
      side: BorderSide(color: p.border),
      labelStyle: text.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
      secondaryLabelStyle: text.bodyMedium?.copyWith(color: scheme.onPrimary, fontWeight: FontWeight.w600),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.pill)),
      showCheckmark: false,
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: SegmentedButton.styleFrom(
        selectedBackgroundColor: scheme.primary,
        selectedForegroundColor: scheme.onPrimary,
        side: BorderSide(color: p.border),
        visualDensity: VisualDensity.compact,
      ),
    ),
    listTileTheme: ListTileThemeData(iconColor: p.accent, textColor: p.text, minTileHeight: 56),
    progressIndicatorTheme: ProgressIndicatorThemeData(color: p.accent),
    badgeTheme: BadgeThemeData(backgroundColor: p.sale, textColor: Colors.white),
  );
}
