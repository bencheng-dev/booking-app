import 'package:booking_app/core/router/redirect.dart';
import 'package:booking_app/features/auth/domain/auth_models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fakes.dart';

void main() {
  const loading = AsyncLoading<AuthSession?>();
  const loggedOut = AsyncData<AuthSession?>(null);
  final customer = AsyncData<AuthSession?>(session());
  final owner = AsyncData<AuthSession?>(
    session(
      user: const User(id: 2, email: 'o@example.com', displayName: 'O', role: UserRole.owner, locale: 'ja'),
    ),
  );

  test('shows the splash screen while the saved session is being read', () {
    expect(redirectFor(loading, '/shops'), '/splash');
    expect(redirectFor(loading, '/splash'), isNull);
  });

  test('logged-out users can only see login and register', () {
    expect(redirectFor(loggedOut, '/shops'), '/login');
    expect(redirectFor(loggedOut, '/owner/bookings'), '/login');
    expect(redirectFor(loggedOut, '/splash'), '/login');
    expect(redirectFor(loggedOut, '/login'), isNull);
    expect(redirectFor(loggedOut, '/register'), isNull);
  });

  test('a failed session restore counts as logged out', () {
    expect(redirectFor(AsyncError<AuthSession?>(Exception('x'), StackTrace.empty), '/shops'), '/login');
  });

  test('customers land on shops and are kept out of the owner area', () {
    expect(redirectFor(customer, '/login'), '/shops');
    expect(redirectFor(customer, '/splash'), '/shops');
    expect(redirectFor(customer, '/owner/bookings'), '/shops');
    expect(redirectFor(customer, '/shops/3'), isNull);
    expect(redirectFor(customer, '/bookings/9/reschedule'), isNull);
  });

  test('owners land on their bookings and are kept out of the customer area', () {
    expect(redirectFor(owner, '/login'), '/owner/bookings');
    expect(redirectFor(owner, '/shops'), '/owner/bookings');
    expect(redirectFor(owner, '/owner/shop/hours'), isNull);
  });
}
