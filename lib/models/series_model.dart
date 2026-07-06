class Series {
  final String id;
  final String title;
  final String arabicTitle;
  final String description;
  final String? arabicDescription;
  final String posterUrl;
  final String? backdropUrl;
  final double rating;
  final int startYear;
  final int? endYear;
  final String genre;
  final String? creator;
  final String? country;
  final int totalSeasons;
  final List<Season> seasons;
  final List<String> cast;
  final bool isFavorite;
  final int viewCount;
  final DateTime? addedDate;

  Series({
    required this.id,
    required this.title,
    required this.arabicTitle,
    required this.description,
    this.arabicDescription,
    required this.posterUrl,
    this.backdropUrl,
    required this.rating,
    required this.startYear,
    this.endYear,
    required this.genre,
    this.creator,
    this.country,
    required this.totalSeasons,
    required this.seasons,
    required this.cast,
    this.isFavorite = false,
    this.viewCount = 0,
    this.addedDate,
  });

  factory Series.fromJson(Map<String, dynamic> json) {
    return Series(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      arabicTitle: json['arabicTitle'] ?? json['title'] ?? '',
      description: json['description'] ?? '',
      arabicDescription: json['arabicDescription'],
      posterUrl: json['posterUrl'] ?? '',
      backdropUrl: json['backdropUrl'],
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      startYear: json['startYear'] ?? DateTime.now().year,
      endYear: json['endYear'],
      genre: json['genre'] ?? 'أخرى',
      creator: json['creator'],
      country: json['country'],
      totalSeasons: json['totalSeasons'] ?? 0,
      seasons: (json['seasons'] as List?)?.map((s) => Season.fromJson(s)).toList() ?? [],
      cast: List<String>.from(json['cast'] ?? []),
      viewCount: json['viewCount'] ?? 0,
      addedDate: json['addedDate'] != null ? DateTime.parse(json['addedDate']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'arabicTitle': arabicTitle,
      'description': description,
      'arabicDescription': arabicDescription,
      'posterUrl': posterUrl,
      'backdropUrl': backdropUrl,
      'rating': rating,
      'startYear': startYear,
      'endYear': endYear,
      'genre': genre,
      'creator': creator,
      'country': country,
      'totalSeasons': totalSeasons,
      'seasons': seasons.map((s) => s.toJson()).toList(),
      'cast': cast,
      'viewCount': viewCount,
      'addedDate': addedDate?.toIso8601String(),
    };
  }
}

class Season {
  final String id;
  final int seasonNumber;
  final int episodeCount;
  final List<Episode> episodes;
  final int releaseYear;
  final double? rating;

  Season({
    required this.id,
    required this.seasonNumber,
    required this.episodeCount,
    required this.episodes,
    required this.releaseYear,
    this.rating,
  });

  factory Season.fromJson(Map<String, dynamic> json) {
    return Season(
      id: json['id']?.toString() ?? '',
      seasonNumber: json['seasonNumber'] ?? 1,
      episodeCount: json['episodeCount'] ?? 0,
      episodes: (json['episodes'] as List?)?.map((e) => Episode.fromJson(e)).toList() ?? [],
      releaseYear: json['releaseYear'] ?? DateTime.now().year,
      rating: (json['rating'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'seasonNumber': seasonNumber,
      'episodeCount': episodeCount,
      'episodes': episodes.map((e) => e.toJson()).toList(),
      'releaseYear': releaseYear,
      'rating': rating,
    };
  }
}

class Episode {
  final String id;
  final int episodeNumber;
  final String title;
  final String? arabicTitle;
  final String? description;
  final String? thumbnailUrl;
  final String? videoUrl;
  final int? duration; // in minutes
  final double? rating;
  final DateTime? airDate;
  final bool isWatched;
  final int? watchedProgress; // in seconds

  Episode({
    required this.id,
    required this.episodeNumber,
    required this.title,
    this.arabicTitle,
    this.description,
    this.thumbnailUrl,
    this.videoUrl,
    this.duration,
    this.rating,
    this.airDate,
    this.isWatched = false,
    this.watchedProgress,
  });

  factory Episode.fromJson(Map<String, dynamic> json) {
    return Episode(
      id: json['id']?.toString() ?? '',
      episodeNumber: json['episodeNumber'] ?? 1,
      title: json['title'] ?? '',
      arabicTitle: json['arabicTitle'],
      description: json['description'],
      thumbnailUrl: json['thumbnailUrl'],
      videoUrl: json['videoUrl'],
      duration: json['duration'],
      rating: (json['rating'] as num?)?.toDouble(),
      airDate: json['airDate'] != null ? DateTime.parse(json['airDate']) : null,
      isWatched: json['isWatched'] ?? false,
      watchedProgress: json['watchedProgress'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'episodeNumber': episodeNumber,
      'title': title,
      'arabicTitle': arabicTitle,
      'description': description,
      'thumbnailUrl': thumbnailUrl,
      'videoUrl': videoUrl,
      'duration': duration,
      'rating': rating,
      'airDate': airDate?.toIso8601String(),
      'isWatched': isWatched,
      'watchedProgress': watchedProgress,
    };
  }
}
