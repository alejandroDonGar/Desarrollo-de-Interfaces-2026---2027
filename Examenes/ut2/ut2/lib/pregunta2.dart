import 'package:flutter/material.dart';

void main() => runApp(const HeladeriaApp());

class HeladeriaApp extends StatelessWidget {
  const HeladeriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaHeladeria(),
    );
  }
}

class PantallaHeladeria extends StatefulWidget {
  const PantallaHeladeria({super.key});

  @override
  State<PantallaHeladeria> createState() => _PantallaHeladeriaState();
}

class _PantallaHeladeriaState extends State<PantallaHeladeria> {
  String sabor = 'Fresa';
  int bolas = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF4E6),
      appBar: AppBar(
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        title: const Text('Heladería La Orotava'),
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ✏️ Conecta cada hijo con el padre
              CartelSabor(),
              SizedBox(height: 24),
              SelectorSabor(),
              SizedBox(height: 24),
              ContadorBolas(),
              SizedBox(height: 32),
              BotonVaciar(),
            ],
          ),
        ),
      ),
    );
  }
}

// ✏️ Muestra el sabor elegido
class CartelSabor extends StatelessWidget {
  const CartelSabor({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 12)],
      ),
      child: const Column(
        children: [
          Icon(Icons.icecream, size: 64, color: Colors.pink),
          SizedBox(height: 8),
          Text(
            'Sabor: ?',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

// ✏️ Al pulsar un sabor, el padre tiene que saber cuál se ha elegido
class SelectorSabor extends StatelessWidget {
  const SelectorSabor({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: [
        ElevatedButton(onPressed: () {}, child: const Text('Fresa')),
        ElevatedButton(onPressed: () {}, child: const Text('Chocolate')),
        ElevatedButton(onPressed: () {}, child: const Text('Gofio')),
      ],
    );
  }
}

// ✏️ Muestra las bolas y propone al padre una más o una menos
class ContadorBolas extends StatelessWidget {
  const ContadorBolas({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          iconSize: 40,
          color: Colors.pink,
          icon: const Icon(Icons.remove_circle),
          onPressed: () {},
        ),
        const SizedBox(width: 12),
        const Text(
          '? bolas',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        ),
        const SizedBox(width: 12),
        IconButton(
          iconSize: 40,
          color: Colors.pink,
          icon: const Icon(Icons.add_circle),
          onPressed: () {},
        ),
      ],
    );
  }
}

// ✏️ Al pulsarlo, avisa al padre de que hay que vaciar la tarrina
class BotonVaciar extends StatelessWidget {
  const BotonVaciar({super.key});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: const Icon(Icons.delete_outline),
      label: const Text('Vaciar tarrina'),
    );
  }
}

//* Código original:
/*
import 'package:flutter/material.dart';

void main() => runApp(const HeladeriaApp());

class HeladeriaApp extends StatelessWidget {
  const HeladeriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaHeladeria(),
    );
  }
}

class PantallaHeladeria extends StatefulWidget {
  const PantallaHeladeria({super.key});

  @override
  State<PantallaHeladeria> createState() => _PantallaHeladeriaState();
}

class _PantallaHeladeriaState extends State<PantallaHeladeria> {
  String sabor = 'Fresa';
  int bolas = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF4E6),
      appBar: AppBar(
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        title: const Text('Heladería La Orotava'),
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ✏️ Conecta cada hijo con el padre
              CartelSabor(),
              SizedBox(height: 24),
              SelectorSabor(),
              SizedBox(height: 24),
              ContadorBolas(),
              SizedBox(height: 32),
              BotonVaciar(),
            ],
          ),
        ),
      ),
    );
  }
}

// ✏️ Muestra el sabor elegido
class CartelSabor extends StatelessWidget {
  const CartelSabor({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 12)],
      ),
      child: const Column(
        children: [
          Icon(Icons.icecream, size: 64, color: Colors.pink),
          SizedBox(height: 8),
          Text(
            'Sabor: ?',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

// ✏️ Al pulsar un sabor, el padre tiene que saber cuál se ha elegido
class SelectorSabor extends StatelessWidget {
  const SelectorSabor({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: [
        ElevatedButton(onPressed: () {}, child: const Text('Fresa')),
        ElevatedButton(onPressed: () {}, child: const Text('Chocolate')),
        ElevatedButton(onPressed: () {}, child: const Text('Gofio')),
      ],
    );
  }
}

// ✏️ Muestra las bolas y propone al padre una más o una menos
class ContadorBolas extends StatelessWidget {
  const ContadorBolas({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          iconSize: 40,
          color: Colors.pink,
          icon: const Icon(Icons.remove_circle),
          onPressed: () {},
        ),
        const SizedBox(width: 12),
        const Text(
          '? bolas',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        ),
        const SizedBox(width: 12),
        IconButton(
          iconSize: 40,
          color: Colors.pink,
          icon: const Icon(Icons.add_circle),
          onPressed: () {},
        ),
      ],
    );
  }
}

// ✏️ Al pulsarlo, avisa al padre de que hay que vaciar la tarrina
class BotonVaciar extends StatelessWidget {
  const BotonVaciar({super.key});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: const Icon(Icons.delete_outline),
      label: const Text('Vaciar tarrina'),
    );
  }
}
*/