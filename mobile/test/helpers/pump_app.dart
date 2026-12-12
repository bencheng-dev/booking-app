import 'package:booking_app/core/l10n/l10n.dart';
import 'package:booking_app/core/l10n/locale_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tzdata;

/// One-time setup every widget test needs (time zones, date names).
Future<void> setUpWidgetTests() async {
  tzdata.initializeTimeZones();
  await initializeDateFormatting();
}

/// Shows [child] inside the same localization setup as the real app, with fake providers.
Future<void> pumpApp(
  WidgetTester tester,
  Widget child, {
  List<Override> overrides = const [],
  Locale locale = traditionalChinese,
}) async {
  // A tall window so long forms fit without scrolling.
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();

  await tester.pumpWidget(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs), ...overrides],
      retry: (_, _) => null, // fail immediately in tests instead of retrying
      child: MaterialApp(
        locale: locale,
        supportedLocales: appSupportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: child,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

AppLocalizations l10nFor(Locale locale) => lookupAppLocalizations(locale);
