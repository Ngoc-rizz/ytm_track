import '../../domain/entities/video_stat.dart';

class VideoStatModel extends VideoStat {
  VideoStatModel({
    required super.totalStreams,
    required super.totalMinutesStreamed,
    required super.totalHoursStreamed,
    required super.totalDaysStreamed,
    required super.totalTracks,
    required super.totalArtists,
    required super.totalAlbums,
    required super.hourlyStreams,
    required super.hourlyMinutes,
  });

  factory VideoStatModel.fromJson(Map<String, dynamic> json) {
    Map<int, int> parseHourlyData(List<dynamic>? hourlyList) {
      final Map<int, int> hourlyMap = {};

      for (int i = 0; i < 24; i++) {
        hourlyMap[i] = 0;
      }

      if (hourlyList != null) {
        for (var item in hourlyList) {
          int localHour = item['hour'] ?? 0;
          double value = (item['value'] as num?)?.toDouble() ?? 0.0;
          hourlyMap[localHour] = value.round();
        }
      }
      return hourlyMap;
    }

    return VideoStatModel(
      totalStreams: json['totalStream'] ?? 0,
      totalMinutesStreamed:
          (json['totalMinutesStreamed'] as num?)?.toDouble() ?? 0.0,
      totalHoursStreamed:
          (json['totalHoursStreamed'] as num?)?.toDouble() ?? 0.0,
      totalDaysStreamed: (json['totalDaysStreamed'] as num?)?.toDouble() ?? 0.0,

      totalTracks: json['totalDifferentTracks'] ?? 0,
      totalArtists: json['totalDifferentArtists'] ?? 0,
      totalAlbums:
          json['totalDifferentAlbums'] ?? 0, // Fallback nếu backend chưa có

      hourlyStreams: parseHourlyData(json['streamsByHour']),
      hourlyMinutes: parseHourlyData(json['minutesByHour']),
    );
  }
}

// Extension nhỏ để tránh lỗi crash khi ép kiểu dữ liệu số từ JSON
extension NumExtension on num {
  double trimToDouble() => toDouble();
}
