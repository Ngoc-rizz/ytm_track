class VideoStat {
  final int totalStreams;
  final double totalMinutesStreamed;
  final double totalHoursStreamed;
  final double totalDaysStreamed;
  final int totalTracks;
  final int totalArtists;
  final int totalAlbums;
  final Map<int, int> hourlyStreams;
  final Map<int, int> hourlyMinutes;

  const VideoStat({
    required this.totalStreams,
    required this.totalMinutesStreamed,
    required this.totalHoursStreamed,
    required this.totalDaysStreamed,
    required this.totalTracks,
    required this.totalArtists,
    required this.totalAlbums,
    required this.hourlyStreams,
    required this.hourlyMinutes,
  });
}
