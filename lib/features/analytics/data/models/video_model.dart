class VideoModel {
  final String id;
  final String youtubeVideoId;
  final String title;
  final String channelName;
  final int duration;
  final int playCount;
  final int totalDurationSpent;
  final DateTime createdAt;
  final DateTime lastPlayedAt;
  final String thumbnailUrl;

  VideoModel({
    required this.id,
    required this.youtubeVideoId,
    required this.title,
    required this.channelName,
    required this.duration,
    required this.playCount,
    required this.totalDurationSpent,
    required this.createdAt,
    required this.lastPlayedAt,
    required this.thumbnailUrl,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json['id'],
      youtubeVideoId: json['youtubeVideoId'],
      title: json['title'],
      channelName: json['channelName'],
      duration: json['duration'],
      playCount: json['playCount'],
      totalDurationSpent: json['totalDurationSpent'],
      createdAt: DateTime.parse(json['createdAt']),
      lastPlayedAt: DateTime.parse(json['lastPlayedAt']),
      thumbnailUrl: json['thumbnailUrl'],
    );
  }
}
