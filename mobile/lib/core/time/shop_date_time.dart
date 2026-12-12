import 'package:json_annotation/json_annotation.dart';

/// A moment in time as seen in the shop's own time zone.
///
/// The API sends times like `2026-12-15T10:00:00+08:00`. Dart's `DateTime.parse` would convert that to UTC or to
/// the phone's time zone, losing the shop's local "10:00". A user in Tokyo browsing a Taipei shop must still see
/// 10:00, so this class keeps both:
/// - [instant]: the exact moment (UTC), for comparisons and for scheduling reminders
/// - [wallClock]: the shop's local date and time, for display
/// - [raw]: the original string, sent back to the API unchanged
class ShopDateTime implements Comparable<ShopDateTime> {
  ShopDateTime._(this.raw, this.instant, this.wallClock);

  factory ShopDateTime.parse(String value) {
    final match = _offsetSuffix.firstMatch(value);
    if (match == null) {
      throw FormatException('Expected a time with a UTC offset, e.g. +08:00', value);
    }
    final localPart = value.substring(0, match.start);
    return ShopDateTime._(value, DateTime.parse(value).toUtc(), DateTime.parse(localPart));
  }

  static final _offsetSuffix = RegExp(r'([+-]\d{2}:\d{2}|Z)$');

  final String raw;
  final DateTime instant;

  /// Local date/time fields of the shop. Its own time zone flag is meaningless; only read the fields.
  final DateTime wallClock;

  bool isAfter(DateTime moment) => instant.isAfter(moment);

  @override
  int compareTo(ShopDateTime other) => instant.compareTo(other.instant);

  @override
  bool operator ==(Object other) => other is ShopDateTime && other.instant == instant;

  @override
  int get hashCode => instant.hashCode;

  @override
  String toString() => raw;
}

class ShopDateTimeConverter implements JsonConverter<ShopDateTime, String> {
  const ShopDateTimeConverter();

  @override
  ShopDateTime fromJson(String json) => ShopDateTime.parse(json);

  @override
  String toJson(ShopDateTime object) => object.raw;
}
