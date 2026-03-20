import 'package:destinos_app/data/models/place.dart';
import 'package:destinos_app/data/repositories/app_database.dart';
import 'package:drift/drift.dart';

part 'places_dao.g.dart';

@DriftAccessor(tables: [Place])
class PlacesDao extends DatabaseAccessor<AppDatabase> with _$PlacesDaoMixin {
  PlacesDao(super.db);

  Future<List<PlaceData>> getAllPlaces() {
    return (select(
      place,
    )..orderBy([(table) => OrderingTerm.asc(table.name)])).get();
  }

  Future<List<PlaceData>> searchPlaces(String query) {
    return (select(place)
          ..where((table) => table.name.like('%$query%'))
          ..orderBy([(table) => OrderingTerm.asc(table.name)]))
        .get();
  }

  Future<List<String>> getAllCategories() async {
    final result = await customSelect(
      'SELECT DISTINCT category FROM places',
      readsFrom: {place},
    ).get();

    final values = result.map((row) => row.read<String>('category')).toList();
    return values;
  }

  Future<List<PlaceData>> filterByCategory(String category) {
    return (select(place)
          ..where((table) => table.category.equals(category))
          ..orderBy([(table) => OrderingTerm.asc(table.name)]))
        .get();
  }

  Future<bool> updateFavorite(PlaceData placeData) async {
    final result = await (update(place)
      ..where((p) => p.id.equals(placeData.id)))
        .write(
          PlaceCompanion(favorite: Value(placeData.favorite)
        ),
      );

    return result > 0;
  }
}
