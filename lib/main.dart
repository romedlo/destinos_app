import 'package:destinos_app/ui/shared/home_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const DestinosApp());
}

class DestinosApp extends StatelessWidget {
  const DestinosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Destinos App',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(),
    );
  }
}
