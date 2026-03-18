
import 'package:destinos_app/data/dao/places_dao.dart';
import 'package:destinos_app/data/repositories/app_database.dart';
import 'package:flutter/material.dart';

class PlacesListModel extends ChangeNotifier {
  final PlacesDao _placesDao;

  final List<PlaceData> _places = [];
  List<PlaceData> get places => _places;

  LoadState _loadState = LoadState.loading;
  LoadState get loadState => _loadState;

  PlacesListModel(this._placesDao) {
    getAllPlaces();
  }

  Future<List<PlaceData>> getAllPlaces() async {
    _places.clear();
    _places.addAll(await _placesDao.getAllPlaces());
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
