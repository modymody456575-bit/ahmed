import 'package:flutter/material.dart';
import '../models/series_model.dart';
import '../services/api_service.dart';

class SeriesProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<Series> _allSeries = [];
  List<Series> _trendingSeries = [];
  List<Series> _favoriteSeries = [];
  Series? _selectedSeries;
  bool _isLoading = false;
  String? _error;

  // Getters
  List<Series> get allSeries => _allSeries;
  List<Series> get trendingSeries => _trendingSeries;
  List<Series> get favoriteSeries => _favoriteSeries;
  Series? get selectedSeries => _selectedSeries;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Fetch all series
  Future<void> fetchAllSeries() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _allSeries = await _apiService.fetchSeries();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Fetch trending series
  Future<void> fetchTrendingSeries() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _trendingSeries = await _apiService.fetchTrendingSeries();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Search series
  Future<List<Series>> searchSeries(String query) async {
    try {
      return await _apiService.searchSeries(query);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return [];
    }
  }

  // Get series by ID
  Future<void> fetchSeriesById(String id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _selectedSeries = await _apiService.fetchSeriesById(id);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Filter series by genre
  List<Series> filterByGenre(String genre) {
    return _allSeries.where((series) => series.genre == genre).toList();
  }

  // Toggle favorite
  Future<void> toggleFavorite(Series series) async {
    try {
      await _apiService.toggleFavoriteSeries(series.id);
      if (!_favoriteSeries.any((s) => s.id == series.id)) {
        _favoriteSeries.add(series);
      } else {
        _favoriteSeries.removeWhere((s) => s.id == series.id);
      }
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Fetch favorite series
  Future<void> fetchFavoriteSeries() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _favoriteSeries = await _apiService.fetchFavoriteSeries();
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
