import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../network/api_exception.dart';

export '../../l10n/generated/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  /// intl locale for dates. "zh" alone would format in Simplified Chinese, so use zh_TW.
  String get intlLocale => intlLocaleFor(Localizations.localeOf(this));
}

String intlLocaleFor(Locale locale) => locale.languageCode == 'zh' ? 'zh_TW' : locale.languageCode;

/// Turns any error into a message for the user, in their language.
String errorMessage(AppLocalizations l10n, Object error) {
  if (error is! ApiException) return l10n.errorUnknown;
  if (error.isNetworkError) return l10n.errorNetwork;
  return switch (error.code) {
    ErrorCodes.validationFailed => l10n.errorValidation,
    ErrorCodes.unauthorized || ErrorCodes.invalidRefreshToken => l10n.errorUnauthorized,
    ErrorCodes.forbidden => l10n.errorForbidden,
    ErrorCodes.emailAlreadyRegistered => l10n.errorEmailAlreadyRegistered,
    ErrorCodes.invalidCredentials => l10n.errorInvalidCredentials,
    ErrorCodes.shopNotFound => l10n.errorShopNotFound,
    ErrorCodes.shopAlreadyExists => l10n.errorShopAlreadyExists,
    ErrorCodes.scheduleSettingsLocked => l10n.errorScheduleSettingsLocked,
    ErrorCodes.closedDateAlreadyExists => l10n.errorClosedDateAlreadyExists,
    ErrorCodes.closedDateNotFound => l10n.errorClosedDateNotFound,
    ErrorCodes.bookingNotFound => l10n.errorBookingNotFound,
    ErrorCodes.slotNotAvailable => l10n.errorSlotNotAvailable,
    ErrorCodes.slotAlreadyBooked => l10n.errorSlotAlreadyBooked,
    ErrorCodes.bookingNotModifiable => l10n.errorBookingNotModifiable,
    ErrorCodes.concurrentModification => l10n.errorConcurrentModification,
    _ => l10n.errorUnknown,
  };
}

/// Date/time display. Always pass the shop's wall-clock time (ShopDateTime.wallClock), never the phone's.
class Formats {
  const Formats(this.locale);

  factory Formats.of(BuildContext context) => Formats(context.intlLocale);

  final String locale;

  String date(DateTime d) => DateFormat.yMMMEd(locale).format(d);
  String shortDate(DateTime d) => DateFormat.MMMEd(locale).format(d);
  String time(DateTime d) => DateFormat.Hm(locale).format(d);
  String dateTime(DateTime d) => '${date(d)} ${time(d)}';

  /// 1 = Monday ... 7 = Sunday. 2024-01-01 was a Monday.
  String weekday(int isoDay) => DateFormat.EEEE(locale).format(DateTime(2024, 1, isoDay));

  /// "10:00:00" -> "10:00"
  static String hhmm(String apiTime) => apiTime.length >= 5 ? apiTime.substring(0, 5) : apiTime;
}
