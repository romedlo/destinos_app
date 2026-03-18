
import 'package:destinos_app/data/dao/places_dao.dart';
import 'package:destinos_app/data/models/place.dart';
import 'package:destinos_app/data/utils/db_utils.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Place], daos: [PlacesDao])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final file = await copyDatabase();
    return NativeDatabase(file);
  });
}
