import 'package:flutter/material.dart';

import '../constants/app_icons.dart';
import '../funcations/translation.dart';
import 'glass.dart';

/// Switches between Arabic and English. Shows the language you'd switch to.
class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key, this.onPhoto = false});
  final bool onPhoto;

  @override
  Widget build(BuildContext context) {
    final ar = isArabic(context);
    final label = Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(AppIcons.language, size: 18, color: onPhoto ? Colors.white : null),
      const SizedBox(width: 6),
      Text(ar ? 'English' : 'العربية', style: TextStyle(fontWeight: FontWeight.w600, color: onPhoto ? Colors.white : null)),
    ]);
    final button = InkWell(
      borderRadius: BorderRadius.circular(100),
      onTap: () => changeLanguage(context, ar ? 'en' : 'ar'),
      child: Padding(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9), child: label),
    );
    return onPhoto
        ? Glass(borderRadius: BorderRadius.circular(100), tint: Colors.black.withValues(alpha: .25), border: false, child: button)
        : button;
  }
}
