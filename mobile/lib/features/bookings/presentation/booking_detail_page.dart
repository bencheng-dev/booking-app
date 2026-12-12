import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/notifications/reminder_service.dart';
import '../../../core/router/redirect.dart';
import '../../../core/widgets/async_views.dart';
import '../data/booking_repository.dart';
import '../domain/booking.dart';
import 'booking_providers.dart';
import 'booking_tile.dart';

class BookingDetailPage extends ConsumerStatefulWidget {
  const BookingDetailPage({super.key, required this.bookingId});

  final int bookingId;

  @override
  ConsumerState<BookingDetailPage> createState() => _BookingDetailPageState();
}

class _BookingDetailPageState extends ConsumerState<BookingDetailPage> {
  bool _busy = false;

  Future<void> _cancel() async {
    final l10n = context.l10n;
    final ok = await confirmDialog(
      context,
      title: l10n.cancelBooking,
      message: l10n.cancelBookingConfirm,
      confirmLabel: l10n.confirmCancelBooking,
      dismissLabel: l10n.keepBooking,
    );
    if (!ok) return;
    setState(() => _busy = true);
    try {
      await ref.read(bookingRepositoryProvider).cancel(widget.bookingId);
      await ref.read(reminderSchedulerProvider).cancel(widget.bookingId);
      refreshAfterBookingChange(ref, bookingId: widget.bookingId);
      if (mounted) showMessage(context, l10n.cancelSuccess);
    } on Object catch (e) {
      if (mounted) showMessage(context, errorMessage(l10n, e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final booking = ref.watch(bookingDetailProvider(widget.bookingId));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.bookingDetailTitle)),
      body: AsyncValueView(
        value: booking,
        onRetry: () => ref.invalidate(bookingDetailProvider(widget.bookingId)),
        data: (b) {
          final formats = Formats.of(context);
          final canModify = b.isModifiable(DateTime.now());
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  Expanded(child: Text(b.shopName, style: Theme.of(context).textTheme.headlineSmall)),
                  StatusChip(status: b.status),
                ],
              ),
              const SizedBox(height: 16),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.event),
                title: Text(formats.date(b.startAt.wallClock)),
                subtitle: Text('${formats.time(b.startAt.wallClock)} – ${formats.time(b.endAt.wallClock)}'),
              ),
              if (b.note.isNotEmpty)
                ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.notes), title: Text(b.note)),
              if (b.cancelledBy != null)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.info_outline),
                  title: Text(b.cancelledBy == CancelledBy.owner ? l10n.cancelledByOwner : l10n.cancelledByCustomer),
                ),
              Text(l10n.shopLocalTimeNote(b.shopTimezone), style: Theme.of(context).textTheme.bodySmall),
              if (canModify) ...[
                const SizedBox(height: 24),
                FilledButton.tonalIcon(
                  onPressed: _busy ? null : () => context.go('${Routes.bookings}/${b.id}/reschedule'),
                  icon: const Icon(Icons.edit_calendar),
                  label: Text(l10n.reschedule),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  key: const Key('cancel-booking'),
                  onPressed: _busy ? null : _cancel,
                  icon: const Icon(Icons.cancel_outlined),
                  label: Text(l10n.cancelBooking),
                  style: OutlinedButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
