import 'package:flutter/material.dart';
import 'base_scaffold.dart';

class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      title: 'Práctica 4 - Placeholder',
      currentPage: '/placeholder',
      backgroundColor: Colors.purple.shade50,
      body: const Center(
        child: Text(
          'Aquí puedes añadir tu práctica 4',
          style: TextStyle(fontSize: 22, color: Colors.deepPurple),
        ),
      ),
    );
  }
}
