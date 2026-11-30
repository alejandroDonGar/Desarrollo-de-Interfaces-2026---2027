import 'package:flutter/material.dart';

void main() => runApp(const AforoApp());

class AforoApp extends StatelessWidget {
  const AforoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFE0F7FA),
        appBar: AppBar(
          backgroundColor: const Color(0xFF00838F),
          foregroundColor: Colors.white,
          title: const Text('Aforo · Las Teresitas'),
        ),
        body: const Center(child: ContadorAforo()),
      ),
    );
  }
}

/// Cuenta las personas que hay en la playa.
///
/// - Empieza en [inicial] (0 si no se indica).
/// - «+» suma una persona y «-» resta una.
/// - Sin nadie en la playa, «-» está desactivado.
/// - «Desalojar» vuelve a 0.
class ContadorAforo extends StatefulWidget {
  final int inicial;

  const ContadorAforo({super.key, this.inicial = 0});

  @override
  State<ContadorAforo> createState() => _ContadorAforoState();
}

class _ContadorAforoState extends State<ContadorAforo> {
  late int personas;

  @override
  void initState() {
    super.initState();
    personas = widget.inicial;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(24),
      elevation: 6,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.beach_access, size: 56, color: Color(0xFFFF8F00)),
            const SizedBox(height: 8),
            Text(
              '$personas',
              style: const TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.bold,
                color: Color(0xFF006064),
              ),
            ),
            const Text(
              'personas en la playa',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextButton(
                  key: const Key('salir'),
                  onPressed: personas > 0 ? () => setState(() => personas--) : null,
                  style: TextButton.styleFrom(
                    textStyle: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                  ),
                  child: const Text('-'),
                ),
                const SizedBox(width: 32),
                TextButton(
                  onPressed: () => setState(() => personas++),
                  style: TextButton.styleFrom(
                    textStyle: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                  ),
                  child: const Text('+'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => setState(() => personas = 0),
              child: const Text('Desalojar'),
            ),
          ],
        ),
      ),
    );
  }
}