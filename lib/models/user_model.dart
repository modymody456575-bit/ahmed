class User {
  final String id;
  final String name;
  final String email;
  final String? profileImageUrl;
  final List<String> favoriteMovieIds;
  final List<String> favoriteSeriesIds;
  final List<WatchHistory> watchHistory;
  final DateTime createdAt;
  final bool isPremium;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.profileImageUrl,
    this.favoriteMovieIds = const [],
    this.favoriteSeriesIds = const [],
    this.watchHistory = const [],
    required this.createdAt,
    this.isPremium = false,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      profileImageUrl: json['profileImageUrl'],
      favoriteMovieIds: List<String>.from(json['favoriteMovieIds'] ?? []),
      favoriteSeriesIds: List<String>.from(json['favoriteSeriesIds'] ?? []),
      watchHistory: (json['watchHistory'] as List?)
          ?.map((h) => WatchHistory.fromJson(h))
          .toList() ??
          [],
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      isPremium: json['isPremium'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'profileImageUrl': profileImageUrl,
      'favoriteMovieIds': favoriteMovieIds,
      'favoriteSeriesIds': favoriteSeriesIds,
      'watchHistory': watchHistory.map((h) => h.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'isPremium': isPremium,
    };
  }
}

class WatchHistory {
  final String contentId;
  final String contentType; // 'movie' or 'series'
  final DateTime watchedAt;
  final int? watchedSeconds;
  final bool isCompleted;

  WatchHistory({
    required this.contentId,
    required this.contentType,
    required this.watchedAt,
    this.watchedSeconds,
    this.isCompleted = false,
  });

  factory WatchHistory.fromJson(Map<String, dynamic> json) {
    return WatchHistory(
      contentId: json['contentId'] ?? '',
      contentType: json['contentType'] ?? 'movie',
      watchedAt: DateTime.parse(json['watchedAt'] ?? DateTime.now().toIso8601String()),
      watchedSeconds: json['watchedSeconds'],
      isCompleted: json['isCompleted'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'contentId': contentId,
      'contentType': contentType,
      'watchedAt': watchedAt.toIso8601String(),
      'watchedSeconds': watchedSeconds,
      'isCompleted': isCompleted,
    };
  }
}
