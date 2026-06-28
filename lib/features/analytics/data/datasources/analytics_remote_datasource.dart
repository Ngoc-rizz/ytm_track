import 'package:dio/dio.dart';
import 'package:ytm_tracker/features/analytics/data/models/video_model.dart';
import 'package:ytm_tracker/features/analytics/data/models/video_stat_model.dart';

class AnalyticsRemoteDataSource {
  AnalyticsRemoteDataSource(this._dio);

  final Dio _dio;

  Future<VideoStatModel> fetchVideoStat({
    String timeFrame = 'day',
    String? date,
  }) async {
    final response = await _dio.get(
      '/api/analytics',
      queryParameters: {'timeFrame': timeFrame, 'date': date},
    );
    return VideoStatModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<List<VideoModel>> fetchVideos() async {
    final response = await _dio.get('/api/videos');
    return (response.data as List)
        .map((e) => VideoModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
