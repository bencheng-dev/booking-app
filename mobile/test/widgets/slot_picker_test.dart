import 'package:booking_app/features/shops/data/shop_repository.dart';
import 'package:booking_app/features/shops/domain/shop_models.dart';
import 'package:booking_app/features/shops/presentation/slot_picker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/fakes.dart';
import '../helpers/mocks.dart';
import '../helpers/pump_app.dart';

void main() {
  late MockShopRepository repo;

  setUpAll(() async {
    await setUpWidgetTests();
    registerFallbackValue(DateTime(2026));
  });

  setUp(() => repo = MockShopRepository());

  Availability day({bool closed = false}) => Availability(
        shopId: 1,
        date: '2026-12-15',
        timezone: 'Asia/Taipei',
        closed: closed,
        slots: closed
            ? []
            : [
                slot('2026-12-15T09:00:00+08:00', '2026-12-15T10:00:00+08:00'),
                slot('2026-12-15T10:00:00+08:00', '2026-12-15T11:00:00+08:00', available: false),
                slot('2026-12-15T11:00:00+08:00', '2026-12-15T12:00:00+08:00'),
              ],
      );

  testWidgets('taken slots are shown but cannot be selected', (tester) async {
    when(() => repo.availability(any(), any())).thenAnswer((_) async => day());
    final picked = <Slot?>[];

    await pumpApp(
      tester,
      Scaffold(
        body: SlotPicker(
          shopId: 1,
          timezone: 'Asia/Taipei',
          initialDate: DateTime(2026, 12, 15),
          selected: null,
          onSelected: picked.add,
        ),
      ),
      overrides: [shopRepositoryProvider.overrideWithValue(repo)],
    );

    final taken = tester.widget<ChoiceChip>(find.byKey(const Key('slot-10:00')));
    expect(taken.onSelected, isNull, reason: 'disabled');

    await tester.tap(find.byKey(const Key('slot-10:00')));
    await tester.tap(find.byKey(const Key('slot-11:00')));
    expect(picked, hasLength(1));
    expect(picked.single!.startAt.wallClock.hour, 11);
  });

  testWidgets('a closed day says so instead of showing slots', (tester) async {
    when(() => repo.availability(any(), any())).thenAnswer((_) async => day(closed: true));

    await pumpApp(
      tester,
      Scaffold(
        body: SlotPicker(shopId: 1, timezone: 'Asia/Taipei', selected: null, onSelected: (_) {}),
      ),
      overrides: [shopRepositoryProvider.overrideWithValue(repo)],
    );

    expect(find.text(l10nFor(const Locale('zh')).noSlotsOnDate), findsOneWidget);
    expect(find.byKey(const Key('slot-10:00')), findsNothing);
    expect(find.byType(ChoiceChip), findsWidgets, reason: 'date chips stay, so another day can be picked');
  });
}
