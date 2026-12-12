import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/auth/presentation/auth_controller.dart';
import '../../features/auth/presentation/login_page.dart';
import '../../features/auth/presentation/register_page.dart';
import '../../features/bookings/presentation/booking_detail_page.dart';
import '../../features/bookings/presentation/my_bookings_page.dart';
import '../../features/bookings/presentation/reschedule_page.dart';
import '../../features/owner/presentation/business_hours_page.dart';
import '../../features/owner/presentation/closed_dates_page.dart';
import '../../features/owner/presentation/owner_bookings_page.dart';
import '../../features/owner/presentation/owner_shop_page.dart';
import '../../features/settings/presentation/settings_page.dart';
import '../../features/shops/presentation/shop_detail_page.dart';
import '../../features/shops/presentation/shop_list_page.dart';
import '../l10n/l10n.dart';
import 'redirect.dart';

final routerProvider = Provider<GoRouter>((ref) {
  // go_router re-runs `redirect` whenever this notifier fires; we fire it on every login state change.
  final authChanged = ValueNotifier<int>(0);
  ref.listen(authControllerProvider, (_, _) => authChanged.value++);
  ref.onDispose(authChanged.dispose);

  return GoRouter(
    initialLocation: Routes.splash,
    refreshListenable: authChanged,
    redirect: (context, state) => redirectFor(ref.read(authControllerProvider), state.matchedLocation),
    routes: [
      GoRoute(
        path: Routes.splash,
        builder: (_, _) => const Scaffold(body: Center(child: CircularProgressIndicator())),
      ),
      GoRoute(path: Routes.login, builder: (_, _) => const LoginPage()),
      GoRoute(path: Routes.register, builder: (_, _) => const RegisterPage()),

      // Customer area: three tabs, each keeping its own navigation stack.
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => _TabScaffold(
          shell: shell,
          tabs: [
            (Icons.storefront_outlined, context.l10n.navShops),
            (Icons.event_note_outlined, context.l10n.navBookings),
            (Icons.settings_outlined, context.l10n.navSettings),
          ],
        ),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.shops,
                builder: (_, _) => const ShopListPage(),
                routes: [
                  GoRoute(
                    path: ':shopId',
                    builder: (_, state) => ShopDetailPage(shopId: int.parse(state.pathParameters['shopId']!)),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.bookings,
                builder: (_, _) => const MyBookingsPage(),
                routes: [
                  GoRoute(
                    path: ':bookingId',
                    builder: (_, state) => BookingDetailPage(bookingId: int.parse(state.pathParameters['bookingId']!)),
                    routes: [
                      GoRoute(
                        path: 'reschedule',
                        builder: (_, state) => ReschedulePage(bookingId: int.parse(state.pathParameters['bookingId']!)),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: Routes.settings, builder: (_, _) => const SettingsPage())],
          ),
        ],
      ),

      // Owner area.
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => _TabScaffold(
          shell: shell,
          tabs: [
            (Icons.calendar_month_outlined, context.l10n.navOwnerBookings),
            (Icons.store_outlined, context.l10n.navOwnerShop),
            (Icons.settings_outlined, context.l10n.navSettings),
          ],
        ),
        branches: [
          StatefulShellBranch(
            routes: [GoRoute(path: Routes.ownerBookings, builder: (_, _) => const OwnerBookingsPage())],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.ownerShop,
                builder: (_, _) => const OwnerShopPage(),
                routes: [
                  GoRoute(path: 'hours', builder: (_, _) => const BusinessHoursPage()),
                  GoRoute(path: 'closed-dates', builder: (_, _) => const ClosedDatesPage()),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: Routes.ownerSettings, builder: (_, _) => const SettingsPage())],
          ),
        ],
      ),
    ],
  );
});

class _TabScaffold extends StatelessWidget {
  const _TabScaffold({required this.shell, required this.tabs});

  final StatefulNavigationShell shell;
  final List<(IconData, String)> tabs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        // Tapping the current tab again returns to its first screen.
        onDestinationSelected: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
        destinations: [for (final (icon, label) in tabs) NavigationDestination(icon: Icon(icon), label: label)],
      ),
    );
  }
}
