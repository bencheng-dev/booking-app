import 'package:timezone/timezone.dart' as tz;

/// The API uses plain dates as "yyyy-MM-dd" (the shop's local calendar date).
String formatApiDate(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';

DateTime parseApiDate(String value) => DateTime.parse(value);

/// Today's date in the shop's time zone (not the phone's). Requires the timezone database (loaded in main).
DateTime todayIn(String timezone, {DateTime? now}) {
  final local = tz.TZDateTime.from((now ?? DateTime.now()).toUtc(), tz.getLocation(timezone));
  return DateTime(local.year, local.month, local.day);
}
