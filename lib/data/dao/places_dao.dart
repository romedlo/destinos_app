
import 'package:destinos_app/data/models/place.dart';
import 'package:destinos_app/data/repositories/app_database.dart';
import 'package:drift/drift.dart';

part 'places_dao.g.dart';

@DriftAccessor(tables: [Place])
class PlacesDao extends DatabaseAccessor<AppDatabase>
  with _$PlacesDaoMixin {
  PlacesDao(super.db);

  Future<List<PlaceData>> getAllPlaces() {
    return (
      select(place)
        ..orderBy([
          (table) => OrderingTerm.asc(table.name)
        ])
    ).get();
  }
}
