import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Overridden in main() with the instance loaded at startup.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) => throw UnimplementedError());

/// Traditional Chinese (Taiwan). A bare Locale('zh') makes Flutter's built-in widgets (date picker, time
/// picker, text selection menu) use Simplified Chinese, so the script and region are spelled out.
const traditionalChinese = Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant', countryCode: 'TW');
const japanese = Locale('ja');

/// What MaterialApp offers. Our own texts only care about the language code; Flutter's need the full locale.
const appSupportedLocales = [traditionalChinese, japanese];

/// The language chosen in Settings. null = follow the phone's language.
final localeProvider = NotifierProvider<LocaleController, Locale?>(LocaleController.new);

class LocaleController extends Notifier<Locale?> {
  static const _key = 'app_locale';

  @override
  Locale? build() {
    final code = ref.watch(sharedPreferencesProvider).getString(_key);
    return switch (code) {
      'zh' => traditionalChinese,
      'ja' => japanese,
      _ => null,
    };
  }

  Future<void> set(Locale? locale) async {
    final prefs = ref.read(sharedPreferencesProvider);
    if (locale == null) {
      await prefs.remove(_key);
    } else {
      await prefs.setString(_key, locale.languageCode);
    }
    state = locale;
  }
}

/// The backend stores the user's language as "zh-TW" or "ja".
String apiLocaleCode(Locale locale) => locale.languageCode == 'ja' ? 'ja' : 'zh-TW';

/// The language the app is showing right now, for code that has no BuildContext (e.g. reminder texts).
Locale currentAppLocale(Ref ref) {
  final chosen = ref.read(localeProvider);
  if (chosen != null) return chosen;
  final device = WidgetsBinding.instance.platformDispatcher.locale.languageCode;
  return device == 'ja' ? japanese : traditionalChinese;
}
