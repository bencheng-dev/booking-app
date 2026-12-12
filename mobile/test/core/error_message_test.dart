import 'package:booking_app/core/l10n/l10n.dart';
import 'package:booking_app/core/network/api_exception.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final zh = lookupAppLocalizations(const Locale('zh'));
  final ja = lookupAppLocalizations(const Locale('ja'));

  test('reads the error code from a Problem Details response', () {
    final e = ApiException.fromDio(
      DioException(
        requestOptions: RequestOptions(),
        response: Response(
          requestOptions: RequestOptions(),
          statusCode: 409,
          data: {'status': 409, 'code': 'SLOT_ALREADY_BOOKED', 'detail': 'Someone has just booked this slot.'},
        ),
      ),
    );

    expect(e.statusCode, 409);
    expect(e.code, ErrorCodes.slotAlreadyBooked);
    expect(e.isNetworkError, isFalse);
  });

  test('no response at all means a network problem', () {
    final e = ApiException.fromDio(DioException.connectionError(requestOptions: RequestOptions(), reason: 'refused'));

    expect(e.isNetworkError, isTrue);
  });

  test('each error code is shown in the user\'s language', () {
    const taken = ApiException(statusCode: 409, code: ErrorCodes.slotAlreadyBooked);

    expect(errorMessage(zh, taken), zh.errorSlotAlreadyBooked);
    expect(errorMessage(ja, taken), ja.errorSlotAlreadyBooked);
    expect(errorMessage(zh, taken), isNot(errorMessage(ja, taken)));
  });

  test('every code the backend can send has its own message', () {
    const codes = [
      ErrorCodes.validationFailed,
      ErrorCodes.forbidden,
      ErrorCodes.emailAlreadyRegistered,
      ErrorCodes.invalidCredentials,
      ErrorCodes.shopNotFound,
      ErrorCodes.shopAlreadyExists,
      ErrorCodes.scheduleSettingsLocked,
      ErrorCodes.closedDateAlreadyExists,
      ErrorCodes.closedDateNotFound,
      ErrorCodes.bookingNotFound,
      ErrorCodes.slotNotAvailable,
      ErrorCodes.slotAlreadyBooked,
      ErrorCodes.bookingNotModifiable,
      ErrorCodes.concurrentModification,
    ];
    for (final code in codes) {
      expect(errorMessage(ja, ApiException(code: code)), isNot(ja.errorUnknown), reason: code);
    }
  });

  test('unknown codes and non-API errors fall back to a generic message', () {
    expect(errorMessage(zh, const ApiException(code: 'SOMETHING_NEW')), zh.errorUnknown);
    expect(errorMessage(zh, StateError('bug')), zh.errorUnknown);
    expect(errorMessage(zh, const ApiException(isNetworkError: true)), zh.errorNetwork);
  });
}
