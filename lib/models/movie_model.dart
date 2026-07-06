class Movie {
  final String id;
  final String title;
  final String arabicTitle;
  final String description;
  final String? arabicDescription;
  final String posterUrl;
  final String? backdropUrl;
  final double rating;
  final int releaseYear;
  final String genre;
  final String? director;
  final String? country;
  final int? duration; // in minutes
  final List<String> cast;
  final String? videoUrl;
  final bool isFavorite;
  final int viewCount;
  final DateTime? addedDate;

  Movie({
    required this.id,
    required this.title,
    required this.arabicTitle,
    required this.description,
    this.arabicDescription,
    required this.posterUrl,
    this.backdropUrl,
    required this.rating,
    required this.releaseYear,
    required this.genre,
    this.director,
    this.country,
    this.duration,
    required this.cast,
    this.videoUrl,
    this.isFavorite = false,
    this.viewCount = 0,
    this.addedDate,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      arabicTitle: json['arabicTitle'] ?? json['title'] ?? '',
      description: json['description'] ?? '',
      arabicDescription: json['arabicDescription'],
      posterUrl: json['posterUrl'] ?? '',
      backdropUrl: json['backdropUrl'],
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      releaseYear: json['releaseYear'] ?? DateTime.now().year,
      genre: json['genre'] ?? 'أخرى',
      director: json['director'],
      country: json['country'],
      duration: json['duration'],
      cast: List<String>.from(json['cast'] ?? []),
      videoUrl: json['videoUrl'],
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
      'releaseYear': releaseYear,
      'genre': genre,
      'director': director,
      'country': country,
      'duration': duration,
      'cast': cast,
      'videoUrl': videoUrl,
      'viewCount': viewCount,
      'addedDate': addedDate?.toIso8601String(),
    };
  }
}
