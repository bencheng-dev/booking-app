import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/time/dates.dart';
import '../../../core/widgets/async_views.dart';
import '../domain/shop_models.dart';
import 'shop_providers.dart';

/// Pick a date, then one of that day's slots. Used both for new bookings and for rescheduling.
///
/// Slots someone already holds (or that are in the past) are shown but can't be tapped. The server still has
/// the final say: if another user grabs the slot first, booking returns 409 and the screen refreshes.
class SlotPicker extends ConsumerStatefulWidget {
  const SlotPicker({
    super.key,
    required this.shopId,
    required this.timezone,
    required this.selected,
    required this.onSelected,
    this.initialDate,
    this.days = 14,
  });

  final int shopId;
  final String timezone;
  final Slot? selected;
  final ValueChanged<Slot?> onSelected;

  /// Defaults to today in the shop's time zone.
  final DateTime? initialDate;
  final int days;

  @override
  ConsumerState<SlotPicker> createState() => _SlotPickerState();
}

class _SlotPickerState extends ConsumerState<SlotPicker> {
  late final DateTime _firstDay = todayIn(widget.timezone);
  late DateTime _date = widget.initialDate ?? _firstDay;

  void _selectDate(DateTime date) {
    setState(() => _date = date);
    widget.onSelected(null); // a slot from the previous day no longer applies
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final formats = Formats.of(context);
    final availability = ref.watch(availabilityProvider((shopId: widget.shopId, date: _date)));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.chooseDate, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: widget.days,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              final day = DateTime(_firstDay.year, _firstDay.month, _firstDay.day + i);
              return ChoiceChip(
                key: Key('date-${formatApiDate(day)}'),
                label: Text(formats.shortDate(day)),
                selected: DateUtils.isSameDay(day, _date),
                onSelected: (_) => _selectDate(day),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        Text(l10n.chooseTime, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        AsyncValueView(
          value: availability,
          onRetry: () => ref.invalidate(availabilityProvider((shopId: widget.shopId, date: _date))),
          data: (day) {
            if (day.closed || day.slots.isEmpty) {
              return Padding(padding: const EdgeInsets.symmetric(vertical: 16), child: Text(l10n.noSlotsOnDate));
            }
            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final slot in day.slots)
                  ChoiceChip(
                    key: Key('slot-${formats.time(slot.startAt.wallClock)}'),
                    label: Text(formats.time(slot.startAt.wallClock)),
                    selected: widget.selected?.startAt == slot.startAt,
                    onSelected: slot.available ? (_) => widget.onSelected(slot) : null,
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 8),
        Text(l10n.shopLocalTimeNote(widget.timezone), style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
