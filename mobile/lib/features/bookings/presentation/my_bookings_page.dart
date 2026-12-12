import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/router/redirect.dart';
import '../../../core/widgets/async_views.dart';
import '../domain/booking.dart';
import 'booking_providers.dart';
import 'booking_tile.dart';

class MyBookingsPage extends StatelessWidget {
  const MyBookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.navBookings),
          bottom: TabBar(
            tabs: [
              Tab(text: l10n.upcoming),
              Tab(text: l10n.past),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _BookingList(scope: BookingScope.upcoming, emptyMessage: l10n.noUpcomingBookings),
            _BookingList(scope: BookingScope.past, emptyMessage: l10n.noPastBookings),
          ],
        ),
      ),
    );
  }
}

class _BookingList extends ConsumerWidget {
  const _BookingList({required this.scope, required this.emptyMessage});

  final BookingScope scope;
  final String emptyMessage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookings = ref.watch(myBookingsProvider(scope));
    return RefreshIndicator(
      onRefresh: () => ref.refresh(myBookingsProvider(scope).future),
      child: AsyncValueView(
        value: bookings,
        onRetry: () => ref.invalidate(myBookingsProvider(scope)),
        data: (list) => list.isEmpty
            ? ListView(
                children: [SizedBox(height: 300, child: EmptyView(message: emptyMessage))],
              )
            : ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, i) =>
                    BookingTile(booking: list[i], onTap: () => context.go('${Routes.bookings}/${list[i].id}')),
              ),
      ),
    );
  }
}
