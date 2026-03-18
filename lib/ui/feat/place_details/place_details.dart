import 'package:flutter/material.dart';

class PlaceDetails extends StatefulWidget {
  const PlaceDetails({super.key});

  @override
  State<PlaceDetails> createState() => _PlaceDetailsState();
}

class _PlaceDetailsState extends State<PlaceDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detalles del destino')),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Container(
              color: Colors.grey[300],
              width: .infinity,
              height: 250,
              child: Icon(Icons.landscape, size: 50,),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: .start,
                mainAxisSize: .min,
                children: [
                  Text(
                    'Destino 1',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 50),
                    child: Text(
                      'Lorem ipsum dolor sit amet consequectur dolor sit amet',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
