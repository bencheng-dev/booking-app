import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/time/dates.dart';
import '../../bookings/domain/booking.dart';
import '../../shops/domain/shop_models.dart';
import '../domain/owner_models.dart';

final ownerRepositoryProvider = Provider<OwnerRepository>((ref) => OwnerRepository(ref.watch(dioProvider)));

class OwnerRepository {
  OwnerRepository(this._dio);

  final Dio _dio;
  static const _base = '/api/v1/owner/shop';

  Future<ShopDetail> myShop() => guardApi(() async {
        final res = await _dio.get<Map<String, dynamic>>(_base);
        return ShopDetail.fromJson(res.data!);
      });

  Future<ShopDetail> createShop(ShopInput input) => guardApi(() async {
        final res = await _dio.post<Map<String, dynamic>>(_base, data: input.toJson());
        return ShopDetail.fromJson(res.data!);
      });

  Future<ShopDetail> updateShop(ShopInput input) => guardApi(() async {
        final res = await _dio.put<Map<String, dynamic>>(_base, data: input.toJson());
        return ShopDetail.fromJson(res.data!);
      });

  Future<List<BusinessHour>> replaceBusinessHours(List<BusinessHour> hours) => guardApi(() async {
        final res = await _dio.put<List<dynamic>>('$_base/business-hours',
            data: {'hours': hours.map((h) => h.toJson()).toList()});
        return res.data!.map((e) => BusinessHour.fromJson(e as Map<String, dynamic>)).toList();
      });

  Future<List<ClosedDate>> closedDates() => guardApi(() async {
        final res = await _dio.get<List<dynamic>>('$_base/closed-dates');
        return res.data!.map((e) => ClosedDate.fromJson(e as Map<String, dynamic>)).toList();
      });

  Future<void> addClosedDate(DateTime date, String reason) => guardApi(() async {
        await _dio.post<void>('$_base/closed-dates', data: {'date': formatApiDate(date), 'reason': reason});
      });

  Future<void> removeClosedDate(String date) => guardApi(() async {
        await _dio.delete<void>('$_base/closed-dates/$date');
      });

  Future<List<Booking>> bookingsOn(DateTime date) => guardApi(() async {
        final res = await _dio.get<List<dynamic>>('$_base/bookings', queryParameters: {'date': formatApiDate(date)});
        return res.data!.map((e) => Booking.fromJson(e as Map<String, dynamic>)).toList();
      });

  Future<Booking> cancelBooking(int id) => guardApi(() async {
        final res = await _dio.post<Map<String, dynamic>>('/api/v1/owner/bookings/$id/cancel');
        return Booking.fromJson(res.data!);
      });
}
