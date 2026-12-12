import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/time/shop_date_time.dart';
import '../domain/booking.dart';

final bookingRepositoryProvider = Provider<BookingRepository>((ref) => BookingRepository(ref.watch(dioProvider)));

class BookingRepository {
  BookingRepository(this._dio);

  final Dio _dio;

  Future<Booking> create({required int shopId, required ShopDateTime startAt, String note = ''}) =>
      guardApi(() async {
        final res = await _dio.post<Map<String, dynamic>>('/api/v1/bookings',
            data: {'shopId': shopId, 'startAt': startAt.raw, 'note': note});
        return Booking.fromJson(res.data!);
      });

  Future<List<Booking>> mine(BookingScope scope) => guardApi(() async {
        final res = await _dio.get<List<dynamic>>('/api/v1/bookings/me',
            queryParameters: {'scope': scope == BookingScope.past ? 'PAST' : 'UPCOMING'});
        return res.data!.map((e) => Booking.fromJson(e as Map<String, dynamic>)).toList();
      });

  Future<Booking> get(int id) => guardApi(() async {
        final res = await _dio.get<Map<String, dynamic>>('/api/v1/bookings/$id');
        return Booking.fromJson(res.data!);
      });

  Future<Booking> cancel(int id) => guardApi(() async {
        final res = await _dio.post<Map<String, dynamic>>('/api/v1/bookings/$id/cancel');
        return Booking.fromJson(res.data!);
      });

  Future<Booking> reschedule(int id, ShopDateTime startAt) => guardApi(() async {
        final res = await _dio.post<Map<String, dynamic>>('/api/v1/bookings/$id/reschedule',
            data: {'startAt': startAt.raw});
        return Booking.fromJson(res.data!);
      });
}
