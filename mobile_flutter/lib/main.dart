import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'core/funcations/responsive.dart';
import 'core/funcations/service_locator.dart';
import 'core/funcations/translation.dart';
import 'zezo_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Draw behind the system bars so the glass bars sit edge to edge.
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  await Future.wait([
    initLocalization(),
    initService(),
    initializeDateFormatting('ar'),
    initializeDateFormatting('en'),
    initScreenUtils(),
  ]);
  runApp(localization(const ZezoApp()));
}
