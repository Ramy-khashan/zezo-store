import '../constants/app_strings.dart';
import 'translation.dart';

class Validate {
  static String? required(String? v) => (v == null || v.trim().isEmpty) ? AppStrings.required.trans : null;

  static String? email(String? v) =>
      (v == null || !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim())) ? AppStrings.invalidEmail.trans : null;

  static String? password(String? v) => (v == null || v.isEmpty) ? AppStrings.enterPassword.trans : null;

  static String? newPassword(String? v) => (v == null || v.length < 8) ? AppStrings.passwordMin.trans : null;

  static String? name(String? v) => (v == null || v.trim().length < 2) ? AppStrings.enterName.trans : null;

  static String? phone(String? v) => (v == null || v.replaceAll(RegExp(r'\D'), '').length < 10) ? AppStrings.phoneInvalid.trans : null;
}
