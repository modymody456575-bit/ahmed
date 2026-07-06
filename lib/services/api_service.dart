import 'package:http/http.dart' as http;
import 'dart:convert';
import '../config/app_config.dart';
import '../models/movie_model.dart';
import '../models/series_model.dart';
import '../models/user_model.dart';

class ApiService {
  final String baseUrl = AppConfig.apiBaseUrl;

  // Helper method to get headers
  Map<String, String> _getHeaders() {
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${AppConfig.getUserToken() ?? ''}',
    };
  }

  // MOVIE ENDPOINTS
  Future<List<Movie>> fetchMovies() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/movies'),
        headers: _getHeaders(),
      ).timeout(const Duration(seconds: AppConfig.requestTimeoutSeconds));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body)['data'] ?? [];
        return data.map((json) => Movie.fromJson(json)).toList();
      } else {
        throw Exception('فشل تحميل الأفلام');
      }
    } catch (e) {
      throw Exception('خطأ: $e');
    }
  }

  Future<List<Movie>> fetchTrendingMovies() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/movies/trending'),
        headers: _getHeaders(),
      ).timeout(const Duration(seconds: AppConfig.requestTimeoutSeconds));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body)['data'] ?? [];
        return data.map((json) => Movie.fromJson(json)).toList();
      } else {
        throw Exception('فشل تحميل الأفلام المتداولة');
      }
    } catch (e) {
      throw Exception('خطأ: $e');
    }
  }

  Future<Movie> fetchMovieById(String id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/movies/$id'),
        headers: _getHeaders(),
      ).timeout(const Duration(seconds: AppConfig.requestTimeoutSeconds));

      if (response.statusCode == 200) {
        return Movie.fromJson(jsonDecode(response.body)['data']);
      } else {
        throw Exception('فشل تحميل تفاصيل الفيلم');
      }
    } catch (e) {
      throw Exception('خطأ: $e');
    }
  }

  Future<List<Movie>> searchMovies(String query) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/movies/search?q=$query'),
        headers: _getHeaders(),
      ).timeout(const Duration(seconds: AppConfig.requestTimeoutSeconds));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body)['data'] ?? [];
        return data.map((json) => Movie.fromJson(json)).toList();
      } else {
        throw Exception('فشل البحث عن الأفلام');
      }
    } catch (e) {
      throw Exception('خطأ: $e');
    }
  }

  Future<List<Movie>> fetchFavoriteMovies() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/movies/favorites'),
        headers: _getHeaders(),
      ).timeout(const Duration(seconds: AppConfig.requestTimeoutSeconds));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body)['data'] ?? [];
        return data.map((json) => Movie.fromJson(json)).toList();
      } else {
        throw Exception('فشل تحميل الأفلام المفضلة');
      }
    } catch (e) {
      throw Exception('خطأ: $e');
    }
  }

  Future<void> toggleFavoriteMovie(String movieId) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/movies/$movieId/toggle-favorite'),
        headers: _getHeaders(),
      ).timeout(const Duration(seconds: AppConfig.requestTimeoutSeconds));

      if (response.statusCode != 200) {
        throw Exception('فشل تعديل الفيلم المفضل');
      }
    } catch (e) {
      throw Exception('خطأ: $e');
    }
  }

  // SERIES ENDPOINTS
  Future<List<Series>> fetchSeries() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/series'),
        headers: _getHeaders(),
      ).timeout(const Duration(seconds: AppConfig.requestTimeoutSeconds));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body)['data'] ?? [];
        return data.map((json) => Series.fromJson(json)).toList();
      } else {
        throw Exception('فشل تحميل المسلسلات');
      }
    } catch (e) {
      throw Exception('خطأ: $e');
    }
  }

  Future<List<Series>> fetchTrendingSeries() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/series/trending'),
        headers: _getHeaders(),
      ).timeout(const Duration(seconds: AppConfig.requestTimeoutSeconds));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body)['data'] ?? [];
        return data.map((json) => Series.fromJson(json)).toList();
      } else {
        throw Exception('فشل تحميل المسلسلات المتداولة');
      }
    } catch (e) {
      throw Exception('خطأ: $e');
    }
  }

  Future<Series> fetchSeriesById(String id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/series/$id'),
        headers: _getHeaders(),
      ).timeout(const Duration(seconds: AppConfig.requestTimeoutSeconds));

      if (response.statusCode == 200) {
        return Series.fromJson(jsonDecode(response.body)['data']);
      } else {
        throw Exception('فشل تحميل تفاصيل المسلسل');
      }
    } catch (e) {
      throw Exception('خطأ: $e');
    }
  }

  Future<List<Series>> searchSeries(String query) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/series/search?q=$query'),
        headers: _getHeaders(),
      ).timeout(const Duration(seconds: AppConfig.requestTimeoutSeconds));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body)['data'] ?? [];
        return data.map((json) => Series.fromJson(json)).toList();
      } else {
        throw Exception('فشل البحث عن المسلسلات');
      }
    } catch (e) {
      throw Exception('خطأ: $e');
    }
  }

  Future<List<Series>> fetchFavoriteSeries() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/series/favorites'),
        headers: _getHeaders(),
      ).timeout(const Duration(seconds: AppConfig.requestTimeoutSeconds));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body)['data'] ?? [];
        return data.map((json) => Series.fromJson(json)).toList();
      } else {
        throw Exception('فشل تحميل المسلسلات المفضلة');
      }
    } catch (e) {
      throw Exception('خطأ: $e');
    }
  }

  Future<void> toggleFavoriteSeries(String seriesId) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/series/$seriesId/toggle-favorite'),
        headers: _getHeaders(),
      ).timeout(const Duration(seconds: AppConfig.requestTimeoutSeconds));

      if (response.statusCode != 200) {
        throw Exception('فشل تعديل المسلسل المفضل');
      }
    } catch (e) {
      throw Exception('خطأ: $e');
    }
  }

  // USER ENDPOINTS
  Future<User> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      ).timeout(const Duration(seconds: AppConfig.requestTimeoutSeconds));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final token = data['token'];
        if (token != null) {
          await AppConfig.saveUserToken(token);
        }
        return User.fromJson(data['user']);
      } else {
        throw Exception('فشل تسجيل الدخول');
      }
    } catch (e) {
      throw Exception('خطأ: $e');
    }
  }

  Future<User> register(String name, String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
        }),
      ).timeout(const Duration(seconds: AppConfig.requestTimeoutSeconds));

      if (response.statusCode == 201) {
        final data = jsonDecode(response.body);
        final token = data['token'];
        if (token != null) {
          await AppConfig.saveUserToken(token);
        }
        return User.fromJson(data['user']);
      } else {
        throw Exception('فشل التسجيل');
      }
    } catch (e) {
      throw Exception('خطأ: $e');
    }
  }

  Future<void> logout() async {
    try {
      await AppConfig.clearUserToken();
    } catch (e) {
      throw Exception('خطأ: $e');
    }
  }

  Future<User> fetchUserProfile() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/user/profile'),
        headers: _getHeaders(),
      ).timeout(const Duration(seconds: AppConfig.requestTimeoutSeconds));

      if (response.statusCode == 200) {
        return User.fromJson(jsonDecode(response.body)['data']);
      } else {
        throw Exception('فشل تحميل ملف المستخدم');
      }
    } catch (e) {
      throw Exception('خطأ: $e');
    }
  }

  Future<void> addToWatchHistory(String contentId, String contentType) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/user/watch-history'),
        headers: _getHeaders(),
        body: jsonEncode({
          'contentId': contentId,
          'contentType': contentType,
        }),
      ).timeout(const Duration(seconds: AppConfig.requestTimeoutSeconds));

      if (response.statusCode != 200) {
        throw Exception('فشل تحديث سجل المشاهدة');
      }
    } catch (e) {
      throw Exception('خطأ: $e');
    }
  }
}
