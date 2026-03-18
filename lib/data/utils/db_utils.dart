import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

Future<File> copyDatabase() async {
  final dbPath = await getDatabasesPath();
  final path = join(dbPath, 'app_data.db');

  final exists = await databaseExists(path);

  if (!exists) {
    await Directory(dirname(path)).create(recursive: true);

    final data = await rootBundle.load('assets/database/app_data.db');
    final bytes = data.buffer.asUint8List();

    await File(path).writeAsBytes(bytes, flush: true);
  }

  return File(path);
}