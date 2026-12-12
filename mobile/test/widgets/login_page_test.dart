import 'package:booking_app/core/network/api_client.dart';
import 'package:booking_app/core/network/api_exception.dart';
import 'package:booking_app/features/auth/data/auth_repository.dart';
import 'package:booking_app/features/auth/presentation/login_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/fakes.dart';
import '../helpers/mocks.dart';
import '../helpers/pump_app.dart';

void main() {
  late MockAuthRepository repo;
  late MemoryTokenStorage storage;

  setUpAll(setUpWidgetTests);

  setUp(() {
    repo = MockAuthRepository();
    storage = MemoryTokenStorage();
  });

  Future<void> pumpLogin(WidgetTester tester, {Locale locale = const Locale('zh')}) => pumpApp(
        tester,
        const LoginPage(),
        locale: locale,
        overrides: [
          authRepositoryProvider.overrideWithValue(repo),
          tokenStorageProvider.overrideWithValue(storage),
        ],
      );

  testWidgets('empty fields show validation messages and no request is sent', (tester) async {
    await pumpLogin(tester);

    await tester.tap(find.byKey(const Key('login-submit')));
    await tester.pumpAndSettle();

    expect(find.text(l10nFor(const Locale('zh')).validationRequired), findsNWidgets(2));
    verifyNever(() => repo.login(any(), any()));
  });

  testWidgets('wrong password shows the translated error from the error code', (tester) async {
    when(() => repo.login(any(), any())).thenThrow(
        const ApiException(statusCode: 401, code: ErrorCodes.invalidCredentials));
    await pumpLogin(tester, locale: const Locale('ja'));

    await tester.enterText(find.byKey(const Key('login-email')), 'customer@example.com');
    await tester.enterText(find.byKey(const Key('login-password')), 'wrong');
    await tester.tap(find.byKey(const Key('login-submit')));
    await tester.pumpAndSettle();

    expect(find.text(l10nFor(const Locale('ja')).errorInvalidCredentials), findsOneWidget);
    expect(storage.session, isNull);
  });

  testWidgets('successful login saves the session', (tester) async {
    when(() => repo.login('customer@example.com', 'password123')).thenAnswer((_) async => session());
    await pumpLogin(tester);

    await tester.enterText(find.byKey(const Key('login-email')), '  customer@example.com ');
    await tester.enterText(find.byKey(const Key('login-password')), 'password123');
    await tester.tap(find.byKey(const Key('login-submit')));
    await tester.pumpAndSettle();

    expect(storage.session?.accessToken, 'access-1');
  });
}
