import 'dart:io' show Platform;

/// Where the backend runs.
///
/// Override at build time, e.g. `flutter run --dart-define=API_BASE_URL=https://api.example.com`.
/// The defaults point at the local Docker backend: the iOS simulator shares the Mac's network, so it can use
/// localhost; the Android emulator reaches the Mac through the special address 10.0.2.2.
class AppConfig {
  const AppConfig._();

  static const _fromEnvironment = String.fromEnvironment('API_BASE_URL');

  static String get apiBaseUrl {
    if (_fromEnvironment.isNotEmpty) return _fromEnvironment;
    return Platform.isAndroid ? 'http://10.0.2.2:8080' : 'http://localhost:8080';
  }

  /// How long before a booking the reminder notification appears.
  static const reminderLeadTime = Duration(hours: 1);
}
