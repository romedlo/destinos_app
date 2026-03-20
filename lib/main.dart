import 'package:destinos_app/data/dao/places_dao.dart';
import 'package:destinos_app/data/repositories/app_database.dart';
import 'package:destinos_app/ui/feat/places_list/places_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");

  runApp(const DestinosApp());
}

class DestinosApp extends StatelessWidget {
  const DestinosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (_) => AppDatabase()),
        Provider(create: (context) => PlacesDao(context.read<AppDatabase>())),
      ],
      child: MaterialApp(
        title: 'Destinos App',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: PlacesList(),
      ),
    );
  }
}
