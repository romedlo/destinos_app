import 'package:destinos_app/data/dao/places_dao.dart';
import 'package:destinos_app/ui/feat/places_list/place_card.dart';
import 'package:destinos_app/ui/feat/places_list/places_list_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PlacesList extends StatefulWidget {
  const PlacesList({super.key});

  @override
  State<PlacesList> createState() => _PlacesListState();
}

class _PlacesListState extends State<PlacesList> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PlacesListModel(context.read<PlacesDao>()),
      child: Selector<PlacesListModel, LoadState>(
        selector: (context, model) => model.loadState,
        builder: (context, loadState, child) {
          if (loadState == LoadState.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (loadState == LoadState.error) {
            return const Center(child: Text('Error al cargar los destinos'));
          }

          if (context.read<PlacesListModel>().places.isEmpty) {
            return const Center(child: Text('No hay destinos'));
          }

          return GridView.builder(
            padding: .symmetric(vertical: 20),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              childAspectRatio: 0.75,
              crossAxisCount: 2,
              mainAxisSpacing: 5,
              crossAxisSpacing: 5,
            ),
            itemBuilder: (context, index) {
              return PlaceCard(place: context.read<PlacesListModel>().places[index]);
            },
          );
        }
      ),
    );
  }
}
