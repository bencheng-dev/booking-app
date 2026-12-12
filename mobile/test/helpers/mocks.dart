import 'package:booking_app/features/owner/data/owner_repository.dart';
import 'package:booking_app/features/auth/data/auth_repository.dart';
import 'package:booking_app/features/bookings/data/booking_repository.dart';
import 'package:booking_app/features/shops/data/shop_repository.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockShopRepository extends Mock implements ShopRepository {}

class MockBookingRepository extends Mock implements BookingRepository {}

class MockOwnerRepository extends Mock implements OwnerRepository {}
