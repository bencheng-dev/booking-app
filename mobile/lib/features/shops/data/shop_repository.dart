import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/time/dates.dart';
import '../domain/shop_models.dart';

final shopRepositoryProvider = Provider<ShopRepository>((ref) => ShopRepository(ref.watch(dioProvider)));

class ShopRepository {
  ShopRepository(this._dio);

  final Dio _dio;

  Future<ShopPage> search({String keyword = '', int page = 0}) => guardApi(() async {
        final res = await _dio.get<Map<String, dynamic>>('/api/v1/shops', queryParameters: {
          if (keyword.trim().isNotEmpty) 'keyword': keyword.trim(),
          'page': page,
          'size': 50,
        });
        return ShopPage.fromJson(res.data!);
      });

  Future<ShopDetail> detail(int shopId) => guardApi(() async {
        final res = await _dio.get<Map<String, dynamic>>('/api/v1/shops/$shopId');
        return ShopDetail.fromJson(res.data!);
      });

  Future<Availability> availability(int shopId, DateTime date) => guardApi(() async {
        final res = await _dio.get<Map<String, dynamic>>('/api/v1/shops/$shopId/availability',
            queryParameters: {'date': formatApiDate(date)});
        return Availability.fromJson(res.data!);
      });
}
