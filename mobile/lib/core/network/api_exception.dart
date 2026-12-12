import 'package:dio/dio.dart';

/// Error codes sent by the backend in the Problem Details `code` field.
/// The app translates each one, so the backend never deals with languages.
abstract final class ErrorCodes {
  static const validationFailed = 'VALIDATION_FAILED';
  static const unauthorized = 'UNAUTHORIZED';
  static const forbidden = 'FORBIDDEN';
  static const emailAlreadyRegistered = 'EMAIL_ALREADY_REGISTERED';
  static const invalidCredentials = 'INVALID_CREDENTIALS';
  static const invalidRefreshToken = 'INVALID_REFRESH_TOKEN';
  static const shopNotFound = 'SHOP_NOT_FOUND';
  static const shopAlreadyExists = 'SHOP_ALREADY_EXISTS';
  static const scheduleSettingsLocked = 'SCHEDULE_SETTINGS_LOCKED';
  static const closedDateAlreadyExists = 'CLOSED_DATE_ALREADY_EXISTS';
  static const closedDateNotFound = 'CLOSED_DATE_NOT_FOUND';
  static const bookingNotFound = 'BOOKING_NOT_FOUND';
  static const slotNotAvailable = 'SLOT_NOT_AVAILABLE';
  static const slotAlreadyBooked = 'SLOT_ALREADY_BOOKED';
  static const bookingNotModifiable = 'BOOKING_NOT_MODIFIABLE';
  static const concurrentModification = 'CONCURRENT_MODIFICATION';
}

/// Every failed API call is turned into one of these, so the UI only has to handle one error type.
class ApiException implements Exception {
  const ApiException({this.statusCode, this.code, this.detail, this.isNetworkError = false});

  /// Converts Dio's error into an [ApiException], reading the backend's Problem Details body if there is one.
  factory ApiException.fromDio(DioException e) {
    final response = e.response;
    if (response == null) {
      return ApiException(isNetworkError: true, detail: e.message);
    }
    final data = response.data;
    if (data is Map) {
      return ApiException(
        statusCode: response.statusCode,
        code: data['code'] as String?,
        detail: data['detail'] as String?,
      );
    }
    return ApiException(statusCode: response.statusCode);
  }

  final int? statusCode;
  final String? code;
  final String? detail;
  final bool isNetworkError;

  @override
  String toString() => 'ApiException($statusCode, $code, $detail)';
}

/// Runs an API call and rethrows Dio errors as [ApiException].
Future<T> guardApi<T>(Future<T> Function() call) async {
  try {
    return await call();
  } on DioException catch (e) {
    if (e.error is ApiException) throw e.error! as ApiException;
    throw ApiException.fromDio(e);
  }
}
