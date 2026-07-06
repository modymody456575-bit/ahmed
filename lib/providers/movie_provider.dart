import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import '../services/api_service.dart';

class MovieProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<Movie> _allMovies = [];
  List<Movie> _trendingMovies = [];
  List<Movie> _favoriteMovies = [];
  Movie? _selectedMovie;
  bool _isLoading = false;
  String? _error;

  // Getters
  List<Movie> get allMovies => _allMovies;
  List<Movie> get trendingMovies => _trendingMovies;
  List<Movie> get favoriteMovies => _favoriteMovies;
  Movie? get selectedMovie => _selectedMovie;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Fetch all movies
  Future<void> fetchAllMovies() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _allMovies = await _apiService.fetchMovies();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Fetch trending movies
  Future<void> fetchTrendingMovies() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _trendingMovies = await _apiService.fetchTrendingMovies();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Search movies
  Future<List<Movie>> searchMovies(String query) async {
    try {
      return await _apiService.searchMovies(query);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return [];
    }
  }

  // Get movie by ID
  Future<void> fetchMovieById(String id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _selectedMovie = await _apiService.fetchMovieById(id);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Filter movies by genre
  List<Movie> filterByGenre(String genre) {
    return _allMovies.where((movie) => movie.genre == genre).toList();
  }

  // Filter movies by year
  List<Movie> filterByYear(int year) {
    return _allMovies.where((movie) => movie.releaseYear == year).toList();
  }

  // Toggle favorite
  Future<void> toggleFavorite(Movie movie) async {
    try {
      await _apiService.toggleFavoriteMovie(movie.id);
      if (!_favoriteMovies.any((m) => m.id == movie.id)) {
        _favoriteMovies.add(movie);
      } else {
        _favoriteMovies.removeWhere((m) => m.id == movie.id);
      }
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Fetch favorite movies
  Future<void> fetchFavoriteMovies() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _favoriteMovies = await _apiService.fetchFavoriteMovies();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
