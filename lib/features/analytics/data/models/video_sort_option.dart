import 'package:flutter/material.dart';

enum VideoSortOption { recentlyPlayed, totalDuration, playCount, name }

extension VideoSortOptionExt on VideoSortOption {
  String get label {
    switch (this) {
      case VideoSortOption.name:
        return 'Name (A-Z)';
      case VideoSortOption.playCount:
        return 'Most Played';
      case VideoSortOption.recentlyPlayed:
        return 'Recently Played';
      case VideoSortOption.totalDuration:
        return 'Total Duration';
    }
  }

  IconData get icon {
    switch (this) {
      case VideoSortOption.name:
        return Icons.sort_by_alpha;
      case VideoSortOption.playCount:
        return Icons.whatshot;
      case VideoSortOption.recentlyPlayed:
        return Icons.history;
      case VideoSortOption.totalDuration:
        return Icons.timer;
    }
  }
}
