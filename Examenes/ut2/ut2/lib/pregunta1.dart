import 'package:flutter/material.dart';

void main() => runApp(const ObservatorioApp());

class ObservatorioApp extends StatelessWidget {
  const ObservatorioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF0D1B2A),
        appBar: AppBar(
          backgroundColor: const Color(0xFF1B263B),
          foregroundColor: Colors.white,
          title: const Text('Observatorio del Teide'),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: Text(
                'Visibles esta noche',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ),
            TarjetaPlaneta(
              nombre: 'Marte',
              distancia: '225 millones de km',
              color: Colors.red,
              icono: Icons.local_fire_department,
            ),
            TarjetaPlaneta(
              nombre: 'Júpiter',
              distancia: '778 millones de km',
              color: Colors.orange,
              icono: Icons.cyclone,
            ),
            TarjetaPlaneta(
              nombre: 'Saturno',
              distancia: '1.400 millones de km',
            ),
          ],
        ),
      ),
    );
  }
}

class TarjetaPlaneta extends StatelessWidget {
  final String nombre;
  final String distancia;
  final IconData icono;
  final Color color;

  const TarjetaPlaneta({
    super.key,
    required this.nombre,
    required this.distancia,
    this.icono = Icons.public,
    this.color = Colors.indigo,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFF1B263B),
      margin: EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: color,
              child: Icon(icono, color: Colors.white),
            ),
            SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nombre,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(distancia, style: TextStyle(color: Colors.white70)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//* Código original:
/*
import 'package:flutter/material.dart';

void main() => runApp(const ObservatorioApp());

class ObservatorioApp extends StatelessWidget {
  const ObservatorioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF0D1B2A),
        appBar: AppBar(
          backgroundColor: const Color(0xFF1B263B),
          foregroundColor: Colors.white,
          title: const Text('Observatorio del Teide'),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: Text(
                'Visibles esta noche',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ),
            Card(
              color: Color(0xFF1B263B),
              margin: EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: Colors.red,
                      child: Icon(Icons.local_fire_department, color: Colors.white),
                    ),
                    SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Marte',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '225 millones de km',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Card(
              color: Color(0xFF1B263B),
              margin: EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: Colors.orange,
                      child: Icon(Icons.cyclone, color: Colors.white),
                    ),
                    SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Júpiter',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '778 millones de km',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Card(
              color: Color(0xFF1B263B),
              margin: EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: Colors.indigo,
                      child: Icon(Icons.public, color: Colors.white),
                    ),
                    SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Saturno',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '1.400 millones de km',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
*/