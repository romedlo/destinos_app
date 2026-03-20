import 'package:drift/drift.dart';

class Place extends Table {
  @override
  String? get tableName => 'places';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get address => text()();
  TextColumn get category => text()();
  RealColumn get lat => real()();
  RealColumn get lon => real()();
  TextColumn get placeId => text().named('place_id').nullable()();
  TextColumn get photoRef => text().named('photo_reference').nullable()();
  BoolColumn get favorite => boolean().withDefault(const Constant(false))();
}
