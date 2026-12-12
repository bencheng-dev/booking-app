import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../domain/booking.dart';

/// One booking in a list. [showCustomer] is for the owner's view; customers see the shop name instead.
class BookingTile extends StatelessWidget {
  const BookingTile({super.key, required this.booking, this.onTap, this.showCustomer = false, this.trailing});

  final Booking booking;
  final VoidCallback? onTap;
  final bool showCustomer;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final formats = Formats.of(context);
    final start = booking.startAt.wallClock;
    final end = booking.endAt.wallClock;
    final cancelled = booking.status == BookingStatus.cancelled;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        onTap: onTap,
        title: Text(
          showCustomer ? booking.customerName : booking.shopName,
          style: cancelled ? const TextStyle(decoration: TextDecoration.lineThrough) : null,
        ),
        subtitle: Text(
          [
            showCustomer
                ? '${formats.time(start)} – ${formats.time(end)}'
                : '${formats.date(start)}  ${formats.time(start)}',
            if (booking.note.isNotEmpty) booking.note,
          ].join('\n'),
        ),
        isThreeLine: booking.note.isNotEmpty,
        trailing: trailing ?? StatusChip(status: booking.status),
      ),
    );
  }
}

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final BookingStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final confirmed = status == BookingStatus.confirmed;
    return Chip(
      label: Text(confirmed ? l10n.statusConfirmed : l10n.statusCancelled),
      backgroundColor: confirmed ? scheme.primaryContainer : scheme.surfaceContainerHighest,
      visualDensity: VisualDensity.compact,
    );
  }
}
