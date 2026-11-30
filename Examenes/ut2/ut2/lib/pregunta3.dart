import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ✏️ 1. Completa el notificador de cambios
class Taquilla extends ChangeNotifier{
  int entradas = 0;
  void comprar() {
    entradas += 1;
    notifyListeners(); 
  }
  void devolver() {
    if(entradas > 0) {
      entradas -= 1;
    }
    notifyListeners(); 
  }
  int totalEntradas() {
    return entradas * 15;
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Taquilla(),
      child: const CarnavalApp()
    )
  );
}

class CarnavalApp extends StatelessWidget {
  const CarnavalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF2B0A3D),
        appBar: AppBar(
          backgroundColor: const Color(0xFF6A1B9A),
          foregroundColor: Colors.white,
          title: const Text('Carnaval de Santa Cruz'),
          actions: const [InsigniaEntradas()],
        ),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.celebration, size: 96, color: Colors.amber),
              SizedBox(height: 16),
              Text(
                'Gala de la Reina',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                '15 € por entrada',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
              SizedBox(height: 32),
              ContadorEntradas(),
              SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  BotonDevolver(),
                  SizedBox(width: 16),
                  BotonComprar(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ✏️ 3. Muestra en la barra cuántas entradas llevas
class InsigniaEntradas extends StatelessWidget {
  const InsigniaEntradas({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Center(
        child: Chip(
          avatar: const Icon(Icons.confirmation_number, size: 18),
          label: Text('${context.watch<Taquilla>().entradas.toInt()}'),
        ),
      ),
    );
  }
}

// ✏️ 4. Muestra cuántas entradas llevas y lo que cuestan
class ContadorEntradas extends StatelessWidget {
  const ContadorEntradas({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '${context.watch<Taquilla>().entradas.toInt()}',
          style: const TextStyle(
            color: Colors.amber,
            fontSize: 72,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          'Total: ${context.watch<Taquilla>().totalEntradas()} €',
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
      ],
    );
  }
}

// ✏️ 5. Al pulsarlo, compra una entrada
class BotonComprar extends StatelessWidget {
  const BotonComprar({super.key});

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
      ),
      onPressed: () {
        context.read<Taquilla>().comprar();
      },
      icon: const Icon(Icons.add),
      label: const Text('Comprar'),
    );
  }
}

// ✏️ 6. Al pulsarlo, devuelve una entrada
class BotonDevolver extends StatelessWidget {
  const BotonDevolver({super.key});

  @override
  Widget build(BuildContext context) {
    final taquilla = context.watch<Taquilla>();
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(foregroundColor: Colors.white),
      onPressed: () {
        taquilla.devolver();
      },
      icon: const Icon(Icons.remove),
      label: const Text('Devolver'),
    );
  }
}

//* Código original:
/*
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ✏️ 1. Completa el notificador de cambios
class Taquilla {
}

void main() {
  // ✏️ 2. Haz que la taquilla llegue a toda la app
  runApp(const CarnavalApp());
}

class CarnavalApp extends StatelessWidget {
  const CarnavalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF2B0A3D),
        appBar: AppBar(
          backgroundColor: const Color(0xFF6A1B9A),
          foregroundColor: Colors.white,
          title: const Text('Carnaval de Santa Cruz'),
          actions: const [InsigniaEntradas()],
        ),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.celebration, size: 96, color: Colors.amber),
              SizedBox(height: 16),
              Text(
                'Gala de la Reina',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                '15 € por entrada',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
              SizedBox(height: 32),
              ContadorEntradas(),
              SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  BotonDevolver(),
                  SizedBox(width: 16),
                  BotonComprar(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ✏️ 3. Muestra en la barra cuántas entradas llevas
class InsigniaEntradas extends StatelessWidget {
  const InsigniaEntradas({super.key});

  @override
  Widget build(BuildContext context) {
    const entradas = 0;
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Center(
        child: Chip(
          avatar: const Icon(Icons.confirmation_number, size: 18),
          label: Text('$entradas'),
        ),
      ),
    );
  }
}

// ✏️ 4. Muestra cuántas entradas llevas y lo que cuestan
class ContadorEntradas extends StatelessWidget {
  const ContadorEntradas({super.key});

  @override
  Widget build(BuildContext context) {
    const entradas = 0;
    return Column(
      children: [
        Text(
          '$entradas',
          style: const TextStyle(
            color: Colors.amber,
            fontSize: 72,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          'Total: ${entradas * 15} €',
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
      ],
    );
  }
}

// ✏️ 5. Al pulsarlo, compra una entrada
class BotonComprar extends StatelessWidget {
  const BotonComprar({super.key});

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
      ),
      onPressed: () {},
      icon: const Icon(Icons.add),
      label: const Text('Comprar'),
    );
  }
}

// ✏️ 6. Al pulsarlo, devuelve una entrada
class BotonDevolver extends StatelessWidget {
  const BotonDevolver({super.key});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(foregroundColor: Colors.white),
      onPressed: () {},
      icon: const Icon(Icons.remove),
      label: const Text('Devolver'),
    );
  }
}
*/