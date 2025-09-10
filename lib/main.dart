import 'package:flutter/material.dart';

import 'holamundo10.dart';
import 'holamundoincremental.dart';
import 'registro_screen.dart';
import 'piedrapapeltijera.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prácticas Flutter',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      initialRoute: '/hola10',
      routes: {
        '/hola10': (_) => const HolaMundo10(),
        '/incremental': (_) => const HolaMundoIncremental(),
        '/registro': (_) => const RegistroScreen(),
        '/piedrapapeltijera': (_) => const PiedraPapelTijera(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
