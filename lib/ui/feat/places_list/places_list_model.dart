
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

  PlacesListModel(this._placesDao) {
    getAllPlaces();
    getAllCategories();
  }

  Future<List<PlaceData>> getAllPlaces() async {
    _places.clear();
    _places.addAll(await _placesDao.getAllPlaces());
    _loadState = LoadState.loaded;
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

  Future<List<PlaceData>> searchPlaces(String query) async {
    _loadState = LoadState.loading;
    notifyListeners();

    // Aquí simulamos un tiempo de espera
    await Future.delayed(const Duration(milliseconds: 500));

    _places.clear();
    _places.addAll(await _placesDao.searchPlaces(query));
    _loadState = LoadState.loaded;

    notifyListeners();
    return _places;
  }
}

enum LoadState {
  loading,
  loaded,
  error,
}
