import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Arabic (RTL) is the default; English is one tap away in Profile.
class LocaleCubit extends Cubit<Locale> {
  LocaleCubit() : super(const Locale('ar'));

  void toggle() => emit(state.languageCode == 'ar' ? const Locale('en') : const Locale('ar'));

  bool get isArabic => state.languageCode == 'ar';
}
