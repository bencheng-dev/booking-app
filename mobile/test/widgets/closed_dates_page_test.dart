import 'package:booking_app/features/owner/data/owner_repository.dart';
import 'package:booking_app/features/owner/presentation/closed_dates_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/mocks.dart';
import '../helpers/pump_app.dart';

void main() {
  setUpAll(() async {
    await setUpWidgetTests();
    registerFallbackValue(DateTime(2026));
  });

  // Regression: saving this dialog crashed the app (its text controller was disposed while the dialog was
  // still animating closed).
  testWidgets('adding a closed date with a reason saves it without crashing', (tester) async {
    final repo = MockOwnerRepository();
    when(() => repo.closedDates()).thenAnswer((_) async => []);
    when(() => repo.addClosedDate(any(), any())).thenAnswer((_) async {});

    await pumpApp(tester, const ClosedDatesPage(), overrides: [ownerRepositoryProvider.overrideWithValue(repo)]);
    final l10n = l10nFor(const Locale('zh'));

    await tester.tap(find.text(l10n.addClosedDate));
    await tester.pumpAndSettle();
    await tester.tap(find.text(MaterialLocalizations.of(tester.element(find.byType(DatePickerDialog))).okButtonLabel));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '  聖誕節店休 ');
    await tester.tap(find.text(l10n.save));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    final saved = verify(() => repo.addClosedDate(any(), captureAny())).captured;
    expect(saved, ['聖誕節店休']);
  });

  testWidgets('backing out of the reason dialog saves nothing', (tester) async {
    final repo = MockOwnerRepository();
    when(() => repo.closedDates()).thenAnswer((_) async => []);

    await pumpApp(tester, const ClosedDatesPage(), overrides: [ownerRepositoryProvider.overrideWithValue(repo)]);
    final l10n = l10nFor(const Locale('zh'));

    await tester.tap(find.text(l10n.addClosedDate));
    await tester.pumpAndSettle();
    await tester.tap(find.text(MaterialLocalizations.of(tester.element(find.byType(DatePickerDialog))).okButtonLabel));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.cancel));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    verifyNever(() => repo.addClosedDate(any(), any()));
  });
}
