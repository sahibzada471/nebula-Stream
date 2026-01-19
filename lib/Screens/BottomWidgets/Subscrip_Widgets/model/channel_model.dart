// models/channel_model.dart
class Channel {
  final String id;
  final String name;
  final String thumbnailUrl;
  final bool isSubscribed;

  Channel({
    required this.id,
    required this.name,
    required this.thumbnailUrl,
    required this.isSubscribed,
  });
}

// models/video_model.dart
class Video {
  final String id;
  final String title;
  final String channelId;
  final String thumbnailUrl;
  final String duration;
  final int views;
  final DateTime uploadDate;
  final bool isShort;

  Video({
    required this.id,
    required this.title,
    required this.channelId,
    required this.thumbnailUrl,
    required this.duration,
    required this.views,
    required this.uploadDate,
    required this.isShort,
  });
}