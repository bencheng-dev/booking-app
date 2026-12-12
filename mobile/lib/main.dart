import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tzdata;

import 'app.dart';
import 'core/l10n/locale_controller.dart';
import 'core/notifications/reminder_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  tzdata.initializeTimeZones(); // to know "today" in a shop's time zone
  await initializeDateFormatting(); // date names in zh_TW / ja
  final prefs = await SharedPreferences.getInstance();
  await LocalReminderScheduler.instance.init();

  runApp(ProviderScope(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    child: const BookingApp(),
  ));
}
