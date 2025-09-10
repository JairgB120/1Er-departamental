import 'dart:math';
import 'package:flutter/material.dart';
import 'base_scaffold.dart';

class PiedraPapelTijera extends StatefulWidget {
  const PiedraPapelTijera({super.key});

  @override
  State<PiedraPapelTijera> createState() => _PiedraPapelTijeraState();
}

class _PiedraPapelTijeraState extends State<PiedraPapelTijera> {
  final List<String> opciones = ['Piedra', 'Papel', 'Tijera'];
  String? _eleccionUsuario;
  String? _eleccionMaquina;
  String _resultado = '';

  int _puntosUsuario = 0;
  int _puntosMaquina = 0;
  int _ronda = 0;

  void _jugar(String eleccion) {
    final random = Random();
    final eleccionMaq = opciones[random.nextInt(opciones.length)];

    setState(() {
      _eleccionUsuario = eleccion;
      _eleccionMaquina = eleccionMaq;
      _resultado = _determinarGanador(eleccion, eleccionMaq);
      _ronda++;

      if (_resultado == 'Ganaste!') {
        _puntosUsuario++;
      } else if (_resultado == 'Perdiste :(') {
        _puntosMaquina++;
      }
    });
  }

  String _determinarGanador(String usuario, String maquina) {
    if (usuario == maquina) return 'Empate';
    if ((usuario == 'Piedra' && maquina == 'Tijera') ||
        (usuario == 'Papel' && maquina == 'Piedra') ||
        (usuario == 'Tijera' && maquina == 'Papel')) {
      return 'Ganaste!';
    }
    return 'Perdiste :(';
  }

  void _reiniciarJuego() {
    setState(() {
      _eleccionUsuario = null;
      _eleccionMaquina = null;
      _resultado = '';
      _puntosUsuario = 0;
      _puntosMaquina = 0;
      _ronda = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      title: 'Práctica 4: Piedra, Papel o Tijera',
      currentPage: 'PiedraPapelTijera',
      backgroundColor: const Color.fromARGB(255, 243, 234, 141),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, 
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Ronda: $_ronda',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                'Marcador',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Text(
                'Tú: $_puntosUsuario  -  Máquina: $_puntosMaquina',
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 30),
              Text(
                'Elige tu jugada:',
                style: Theme.of(context).textTheme.headlineLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 20,
                children: opciones
                    .map((opcion) => ElevatedButton(
                          onPressed: () => _jugar(opcion),
                          child: Text(opcion),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 40),
              if (_eleccionUsuario != null && _eleccionMaquina != null) ...[
                Text(
                  'Tú elegiste: $_eleccionUsuario',
                  style: const TextStyle(fontSize: 20),
                  textAlign: TextAlign.center,
                ),
                Text(
                  'La máquina eligió: $_eleccionMaquina',
                  style: const TextStyle(fontSize: 20),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Text(
                  _resultado,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: _resultado == 'Ganaste!'
                        ? Colors.green
                        : _resultado == 'Perdiste :('
                            ? Colors.red
                            : Colors.orange,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: _reiniciarJuego,
                icon: const Icon(Icons.refresh),
                label: const Text('Reiniciar Juego'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

