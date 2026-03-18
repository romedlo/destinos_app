import 'package:destinos_app/data/repositories/app_database.dart';
import 'package:destinos_app/ui/feat/place_details/place_details.dart';
import 'package:flutter/material.dart';

class PlaceCard extends StatelessWidget {
  final PlaceData place;

  const PlaceCard({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _openDetails(context),
      child: Card(
        child: Column(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                  ),
                ),
                width: .infinity,
                height: 100,
                child: Icon(Icons.landscape),
              ),
            ),
            Padding(
              padding: const .symmetric(horizontal: 10, vertical: 20),
              child: Text(
                place.name,
                style: TextStyle(fontWeight: FontWeight.bold),
                textAlign: .center,
                maxLines: 2,
                overflow: .ellipsis,
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(10)
                ),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
                child: Text(
                  place.category.toUpperCase(),
                  textAlign: .center,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openDetails(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => PlaceDetails(place: place)));
  }
}
