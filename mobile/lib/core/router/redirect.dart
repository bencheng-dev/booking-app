import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/domain/auth_models.dart';

abstract final class Routes {
  static const splash = '/splash';
  static const login = '/login';
  static const register = '/register';
  static const shops = '/shops';
  static const bookings = '/bookings';
  static const settings = '/settings';
  static const ownerBookings = '/owner/bookings';
  static const ownerShop = '/owner/shop';
  static const ownerSettings = '/owner/settings';
}

/// Decides where the user may go. Pure function, so every rule is unit-tested without building any UI.
///
/// - Still reading the saved session  -> splash screen
/// - Logged out                       -> only login / register
/// - Customer                         -> customer screens only
/// - Owner                            -> /owner/... screens only
String? redirectFor(AsyncValue<AuthSession?> auth, String location) {
  const publicPaths = {Routes.login, Routes.register};

  if (auth.isLoading && !auth.hasValue) {
    return location == Routes.splash ? null : Routes.splash;
  }
  final session = auth.value;
  if (session == null) {
    return publicPaths.contains(location) ? null : Routes.login;
  }

  final isOwner = session.user.role == UserRole.owner;
  final home = isOwner ? Routes.ownerBookings : Routes.shops;
  if (publicPaths.contains(location) || location == Routes.splash) return home;
  if (isOwner != location.startsWith('/owner')) return home;
  return null;
}
