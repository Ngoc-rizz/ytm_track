import 'package:ytm_tracker/features/analytics/data/models/video_model.dart';
import 'package:ytm_tracker/features/analytics/data/models/video_sort_option.dart';

class FormatVideo {
  static String metricText(VideoModel video, VideoSortOption sortOption) {
    switch (sortOption) {
      case VideoSortOption.playCount:
        return '${video.playCount} plays';
      case VideoSortOption.totalDuration:
        return _formatDuration(video.totalDurationSpent);
      case VideoSortOption.recentlyPlayed:
        return _relativeTime(video.createdAt);
      case VideoSortOption.name:
        return '';
    }
  }

  static String _formatDuration(int seconds) {
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    if (h > 0) return '${h}h ${m}m';
    return '${m}m';
  }

  static String _relativeTime(DateTime dt) {
    final diff = DateTime.now().difference(dt);

    if (diff.inSeconds < 60) {
      if (diff.inSeconds <= 5) {
        return 'Just now';
      }
      return '${diff.inSeconds}s ago';
    }

    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}
