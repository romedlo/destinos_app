import 'package:destinos_app/ui/feat/places_list/places_list.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Destinos App'),
      ),
      body: Padding(
        padding: const .symmetric(horizontal: 20),
        child: PlacesList(),
      ),
    );
  }
}
