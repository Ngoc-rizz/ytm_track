import 'package:ytm_tracker/core/network/dio_client.dart';
import 'package:ytm_tracker/features/analytics/data/datasources/analytics_remote_datasource.dart';
import 'package:ytm_tracker/features/analytics/domain/entities/video_stat.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

// 1. Tạo một StateNotifierProvider quản lý trạng thái của VideoStat
final analyticsProvider =
    StateNotifierProvider<AnalyticsNotifier, AsyncValue<VideoStat?>>((ref) {
      final dio = DioClient().dio;
      return AnalyticsNotifier(AnalyticsRemoteDataSource(dio));
    });

// 2. Định nghĩa bộ não xử lý trạng thái (Notifier)
class AnalyticsNotifier extends StateNotifier<AsyncValue<VideoStat?>> {
  AnalyticsNotifier(this._dataSource) : super(const AsyncValue.data(null));

  final AnalyticsRemoteDataSource _dataSource;

  Future<void> fetchAnalyticsData({
    String timeFrame = 'day',
    DateTime? date,
    bool isRefresh = false,
  }) async {
    if (isRefresh) {
      state = AsyncValue.data(state.valueOrNull!);
    } else {
      state = const AsyncValue.loading();
    }
    try {
      final String? formattedDate = date != null
          ? DateFormat('yyyy-MM-dd').format(date)
          : null;

      final videoStatEntity = await _dataSource.fetchVideoStat(
        timeFrame: timeFrame,
        date: formattedDate,
      );
      state = AsyncValue.data(videoStatEntity);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }
}
