import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/notifications/reminder_service.dart';
import '../../../core/router/redirect.dart';
import '../../../core/widgets/async_views.dart';
import '../../bookings/data/booking_repository.dart';
import '../../bookings/presentation/booking_providers.dart';
import '../domain/shop_models.dart';
import 'shop_providers.dart';
import 'slot_picker.dart';

class ShopDetailPage extends ConsumerStatefulWidget {
  const ShopDetailPage({super.key, required this.shopId});

  final int shopId;

  @override
  ConsumerState<ShopDetailPage> createState() => _ShopDetailPageState();
}

class _ShopDetailPageState extends ConsumerState<ShopDetailPage> {
  Slot? _selected;
  final _note = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _book(ShopDetail shop) async {
    final slot = _selected;
    if (slot == null) return;
    final l10n = context.l10n;
    final formats = Formats.of(context);
    final ok = await confirmDialog(
      context,
      title: l10n.bookingConfirmTitle,
      message: l10n.bookingConfirmMessage(shop.name, formats.dateTime(slot.startAt.wallClock)),
    );
    if (!ok || !mounted) return;

    setState(() => _submitting = true);
    try {
      final booking = await ref
          .read(bookingRepositoryProvider)
          .create(shopId: shop.id, startAt: slot.startAt, note: _note.text.trim());
      final reminders = ref.read(reminderSchedulerProvider);
      await reminders.requestPermission(); // asked now, when the user sees why
      await reminders.schedule(booking, reminderTextFor(l10n, formats, booking));
      refreshAfterBookingChange(ref);
      if (!mounted) return;
      // This page stays alive in the Shops tab, so clear it for the next booking.
      setState(() => _selected = null);
      _note.clear();
      showMessage(context, l10n.bookingSuccess);
      context.go('${Routes.bookings}/${booking.id}');
    } on ApiException catch (e) {
      if (!mounted) return;
      showMessage(context, errorMessage(l10n, e));
      if (e.code == ErrorCodes.slotAlreadyBooked || e.code == ErrorCodes.slotNotAvailable) {
        // Someone was faster: reload the slots so the taken one shows as unavailable.
        setState(() => _selected = null);
        ref.invalidate(availabilityProvider);
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final shop = ref.watch(shopDetailProvider(widget.shopId));
    return Scaffold(
      appBar: AppBar(title: Text(shop.value?.name ?? '')),
      body: AsyncValueView(
        value: shop,
        onRetry: () => ref.invalidate(shopDetailProvider(widget.shopId)),
        data: (shop) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (shop.description.isNotEmpty) Text(shop.description),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.place_outlined),
              title: Text(shop.address),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.phone_outlined),
              title: Text(shop.phone),
            ),
            ExpansionTile(
              tilePadding: EdgeInsets.zero,
              leading: const Icon(Icons.schedule),
              title: Text(l10n.businessHours),
              children: [BusinessHoursTable(hours: shop.businessHours)],
            ),
            const Divider(height: 32),
            SlotPicker(
              shopId: shop.id,
              timezone: shop.timezone,
              selected: _selected,
              onSelected: (slot) => setState(() => _selected = slot),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _note,
              maxLength: 200,
              decoration: InputDecoration(labelText: l10n.noteLabel, border: const OutlineInputBorder()),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              key: const Key('book-button'),
              onPressed: _selected == null || _submitting ? null : () => _book(shop),
              icon: const Icon(Icons.event_available),
              label: Text(l10n.bookButton),
            ),
          ],
        ),
      ),
    );
  }
}

class BusinessHoursTable extends StatelessWidget {
  const BusinessHoursTable({super.key, required this.hours});

  final List<BusinessHour> hours;

  @override
  Widget build(BuildContext context) {
    final formats = Formats.of(context);
    final byDay = {for (final h in hours) h.dayOfWeek: h};
    return Column(
      children: [
        for (var day = 1; day <= 7; day++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                SizedBox(width: 120, child: Text(formats.weekday(day))),
                Text(
                  byDay[day] == null
                      ? context.l10n.closedDay
                      : '${Formats.hhmm(byDay[day]!.openTime)} – ${Formats.hhmm(byDay[day]!.closeTime)}',
                ),
              ],
            ),
          ),
      ],
    );
  }
}
