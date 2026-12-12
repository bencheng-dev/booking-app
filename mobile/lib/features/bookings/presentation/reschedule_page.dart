import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/notifications/reminder_service.dart';
import '../../../core/router/redirect.dart';
import '../../../core/widgets/async_views.dart';
import '../../shops/domain/shop_models.dart';
import '../../shops/presentation/shop_providers.dart';
import '../../shops/presentation/slot_picker.dart';
import '../data/booking_repository.dart';
import 'booking_providers.dart';

class ReschedulePage extends ConsumerStatefulWidget {
  const ReschedulePage({super.key, required this.bookingId});

  final int bookingId;

  @override
  ConsumerState<ReschedulePage> createState() => _ReschedulePageState();
}

class _ReschedulePageState extends ConsumerState<ReschedulePage> {
  Slot? _selected;
  bool _submitting = false;

  Future<void> _submit() async {
    final slot = _selected;
    if (slot == null) return;
    final l10n = context.l10n;
    final formats = Formats.of(context);
    setState(() => _submitting = true);
    try {
      final moved = await ref.read(bookingRepositoryProvider).reschedule(widget.bookingId, slot.startAt);
      await ref.read(reminderSchedulerProvider).schedule(moved, reminderTextFor(l10n, formats, moved));
      ref.invalidate(bookingDetailProvider(widget.bookingId));
      ref.invalidate(myBookingsProvider);
      ref.invalidate(availabilityProvider);
      if (!mounted) return;
      showMessage(context, l10n.rescheduleSuccess);
      context.go('${Routes.bookings}/${widget.bookingId}');
    } on ApiException catch (e) {
      if (!mounted) return;
      showMessage(context, errorMessage(l10n, e));
      setState(() => _selected = null);
      ref.invalidate(availabilityProvider);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final booking = ref.watch(bookingDetailProvider(widget.bookingId));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.rescheduleTitle)),
      body: AsyncValueView(
        value: booking,
        data: (b) {
          final formats = Formats.of(context);
          final current = b.startAt.wallClock;
          return ListView(padding: const EdgeInsets.all(16), children: [
            Text(b.shopName, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 4),
            Text('${l10n.currentBooking}: ${formats.dateTime(current)}'),
            const Divider(height: 32),
            SlotPicker(
              shopId: b.shopId,
              timezone: b.shopTimezone,
              initialDate: DateTime(current.year, current.month, current.day),
              selected: _selected,
              onSelected: (slot) => setState(() => _selected = slot),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _selected == null || _submitting ? null : _submit,
              child: Text(l10n.rescheduleButton),
            ),
          ]);
        },
      ),
    );
  }
}
