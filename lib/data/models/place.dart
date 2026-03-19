import 'package:drift/drift.dart';

class Place extends Table {
  @override
  String? get tableName => 'places';

  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get address => text()();
  TextColumn get category => text()();
  RealColumn get lat => real()();
  RealColumn get lon => real()();
  TextColumn get imageUrl => text().named('image_url').nullable()();
}