import 'package:destinos_app/data/dao/places_dao.dart';
import 'package:destinos_app/data/repositories/app_database.dart';
import 'package:flutter/material.dart';

class PlacesListModel extends ChangeNotifier {
  final PlacesDao _placesDao;

  final List<PlaceData> _places = [];
  List<PlaceData> get places => _places;

  LoadState _loadState = LoadState.loading;
  LoadState get loadState => _loadState;

  final List<String> _categories = [];
  List<String> get categories => _categories;

  LoadState _categoriesLoadState = LoadState.loading;
  LoadState get categoriesLoadState => _categoriesLoadState;

  String? _selectedCategory;
  String? get selectedCategory => _selectedCategory;

  final TextEditingController _searchController = TextEditingController();
  TextEditingController get searchController => _searchController;

  PlacesListModel(this._placesDao) {
    getAllPlaces();
    getAllCategories();
  }

  Future<List<PlaceData>> getAllPlaces() async {
    _selectedCategory = null;
    _searchController.clear();
    _loadState = LoadState.loading;
    notifyListeners();

    // Aquí simulamos un tiempo de espera
    await Future.delayed(const Duration(milliseconds: 300));

    try {
      _places.clear();
      _places.addAll(await _placesDao.getAllPlaces());
      _loadState = LoadState.loaded;
    } catch (e) {
      _loadState = LoadState.error;
    }

    notifyListeners();
    return _places;
  }

  Future<List<String>> getAllCategories() async {
    _categories.clear();
    _categories.addAll(await _placesDao.getAllCategories());
    _categoriesLoadState = LoadState.loaded;
    notifyListeners();
    return _categories;
  }

  Future<void> searchPlaces(String query) async {
    _selectedCategory = null;
    _loadState = LoadState.loading;
    notifyListeners();

    // Aquí simulamos un tiempo de espera
    await Future.delayed(const Duration(milliseconds: 300));

    _places.clear();
    _places.addAll(await _placesDao.searchPlaces(query));
    _loadState = LoadState.loaded;

    notifyListeners();
  }

  Future<void> filterByCategory(String category) async {
    _searchController.clear();
    _selectedCategory = category;
    _loadState = LoadState.loading;
    notifyListeners();

    // Aquí simulamos un tiempo de espera
    await Future.delayed(const Duration(milliseconds: 300));

    _places.clear();
    _places.addAll(await _placesDao.filterByCategory(category));
    _loadState = LoadState.loaded;
    notifyListeners();
  }

  Future<void> clearCategoryFilter() async {
    _selectedCategory = null;
    _loadState = LoadState.loading;
    notifyListeners();

    // Aquí simulamos un tiempo de espera
    await Future.delayed(const Duration(milliseconds: 300));

    getAllPlaces();
  }

  Future<void> toggleFavorite(PlaceData place) async {
    final updatedPlace = place.copyWith(favorite: !place.favorite);
    await _placesDao.updateFavorite(updatedPlace);
    notifyListeners();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}

enum LoadState { loading, loaded, error }
