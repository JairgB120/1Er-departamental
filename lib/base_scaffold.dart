import 'package:flutter/material.dart';

class BaseScaffold extends StatelessWidget {
  final String title;
  final Widget body;
  final String currentPage; // debe ser el nombre de la ruta, ej. '/hola10'
  final FloatingActionButton? floatingActionButton;
  final Color? backgroundColor;

  const BaseScaffold({
    super.key,
    required this.title,
    required this.body,
    required this.currentPage,
    this.floatingActionButton,
    this.backgroundColor,
  });

  void _navigate(BuildContext context, String routeName) {
    if (routeName == currentPage) {
      Navigator.pop(context);
      return;
    }
    Navigator.pop(context);
    Navigator.pushReplacementNamed(context, routeName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.deepPurple),
              child: Center(
                child: Text(
                  'Menú de Prácticas',
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.looks_one),
              title: const Text('Práctica 1 - Hola Mundo 10'),
              selected: currentPage == '/hola10',
              onTap: () => _navigate(context, '/hola10'),
            ),
            ListTile(
              leading: const Icon(Icons.looks_two),
              title: const Text('Práctica 2 - Incremental'),
              selected: currentPage == '/incremental',
              onTap: () => _navigate(context, '/incremental'),
            ),
            ListTile(
              leading: const Icon(Icons.looks_3),
              title: const Text('Práctica 3 - Registro'),
              selected: currentPage == '/registro',
              onTap: () => _navigate(context, '/registro'),
            ),
            ListTile(
              leading: const Icon(Icons.looks_4),
              title: const Text('Práctica 4 - Piedra, Papel o Tijera'),
              selected: currentPage == '/piedrapapeltijera',
              onTap: () => _navigate(context, '/piedrapapeltijera'),
            ),
          ],
        ),
      ),
      body: body,
      floatingActionButton: floatingActionButton,
      backgroundColor: backgroundColor ?? Colors.white,
    );
  }
}
