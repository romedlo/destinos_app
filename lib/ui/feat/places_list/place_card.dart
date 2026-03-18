import 'package:destinos_app/ui/feat/place_details/place_details.dart';
import 'package:flutter/material.dart';

class PlaceCard extends StatelessWidget {
  final int index;

  const PlaceCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (context) => PlaceDetails()));
      },
      child: Card(
        child: Column(
          children: [
            Container(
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
            Spacer(),
            Padding(
              padding: const .symmetric(horizontal: 10),
              child: Column(
                mainAxisSize: .min,
                children: [
                  Text(
                    'Destino $index',
                    style: TextStyle(fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: .ellipsis,
                  ),
                  Text(
                    'Descripción del destino $index',
                    textAlign: .center,
                    maxLines: 2,
                    overflow: .ellipsis,
                  ),
                ],
              ),
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
