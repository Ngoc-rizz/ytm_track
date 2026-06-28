import 'package:dio/dio.dart';
import 'package:ytm_tracker/features/analytics/data/models/video_model.dart';

class VideosListRemoteDataSource {
  VideosListRemoteDataSource(this._dio);

  final Dio _dio;

  Future<bool> deleteVideo(String videoId) async {
    try {
      final response = await _dio.delete('/api/Videos/$videoId');
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  Future<List<VideoModel>> fetchVideos() async {
    final response = await _dio.get('/api/Videos/today');
    return (response.data as List)
        .map((e) => VideoModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
