import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/router/redirect.dart';
import '../../../core/time/dates.dart';
import '../../../core/widgets/async_views.dart';
import '../../bookings/domain/booking.dart';
import '../../bookings/presentation/booking_tile.dart';
import '../../shops/domain/shop_models.dart';
import '../data/owner_repository.dart';
import 'owner_providers.dart';

class OwnerBookingsPage extends ConsumerWidget {
  const OwnerBookingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final shop = ref.watch(ownerShopProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.ownerBookingsTitle)),
      body: AsyncValueView(
        value: shop,
        onRetry: () => ref.invalidate(ownerShopProvider),
        data: (shop) => shop == null ? const CreateShopPrompt() : _DayBookings(shop: shop),
      ),
    );
  }
}

class CreateShopPrompt extends StatelessWidget {
  const CreateShopPrompt({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.storefront_outlined, size: 56),
            const SizedBox(height: 12),
            Text(l10n.createShopPrompt, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(onPressed: () => context.go(Routes.ownerShop), child: Text(l10n.createShopTitle)),
          ],
        ),
      ),
    );
  }
}

class _DayBookings extends ConsumerStatefulWidget {
  const _DayBookings({required this.shop});

  final ShopDetail shop;

  @override
  ConsumerState<_DayBookings> createState() => _DayBookingsState();
}

class _DayBookingsState extends ConsumerState<_DayBookings> {
  late DateTime _date = todayIn(widget.shop.timezone);

  void _move(int days) => setState(() => _date = DateTime(_date.year, _date.month, _date.day + days));

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(_date.year - 1),
      lastDate: DateTime(_date.year + 1),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _cancel(Booking booking) async {
    final l10n = context.l10n;
    final ok = await confirmDialog(
      context,
      title: l10n.cancelBooking,
      message: l10n.ownerCancelConfirm(booking.customerName),
      confirmLabel: l10n.confirmCancelBooking,
      dismissLabel: l10n.keepBooking,
    );
    if (!ok) return;
    try {
      await ref.read(ownerRepositoryProvider).cancelBooking(booking.id);
      ref.invalidate(ownerBookingsProvider(_date));
      if (mounted) showMessage(context, l10n.cancelSuccess);
    } on Object catch (e) {
      if (mounted) showMessage(context, errorMessage(l10n, e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bookings = ref.watch(ownerBookingsProvider(_date));
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: [
              IconButton(onPressed: () => _move(-1), icon: const Icon(Icons.chevron_left)),
              Expanded(
                child: TextButton.icon(
                  onPressed: _pickDate,
                  icon: const Icon(Icons.calendar_today, size: 18),
                  label: Text(Formats.of(context).date(_date)),
                ),
              ),
              IconButton(onPressed: () => _move(1), icon: const Icon(Icons.chevron_right)),
            ],
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => ref.refresh(ownerBookingsProvider(_date).future),
            child: AsyncValueView(
              value: bookings,
              onRetry: () => ref.invalidate(ownerBookingsProvider(_date)),
              data: (list) => list.isEmpty
                  ? ListView(
                      children: [SizedBox(height: 300, child: EmptyView(message: l10n.noBookingsOnDate))],
                    )
                  : ListView.builder(
                      itemCount: list.length,
                      itemBuilder: (context, i) {
                        final b = list[i];
                        return BookingTile(
                          booking: b,
                          showCustomer: true,
                          trailing: b.isModifiable(DateTime.now())
                              ? IconButton(
                                  tooltip: l10n.cancelBooking,
                                  icon: const Icon(Icons.cancel_outlined),
                                  onPressed: () => _cancel(b),
                                )
                              : StatusChip(status: b.status),
                        );
                      },
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
