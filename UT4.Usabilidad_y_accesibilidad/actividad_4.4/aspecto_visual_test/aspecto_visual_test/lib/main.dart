import 'package:material_ui/material_ui.dart';

void main() => runApp(const AppRecetas());

// El aspecto se decide UNA vez, en el tema, y lo usan todas las pantallas.
class AppRecetas extends StatelessWidget {
  const AppRecetas({super.key});

  // Un solo color semilla: Material 3 calcula a partir de él toda la paleta.
  static const Color _semilla = Color(0xFFB5541C); // naranja teja

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recetas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _semilla),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _semilla,
          brightness: Brightness.light,
        ),
      ),
      themeMode: ThemeMode.system, // claro u oscuro, según el móvil
      home: const NuevaReceta(),
    );
  }
}

enum Dificultad { facil, media, dificil }

class NuevaReceta extends StatefulWidget {
  const NuevaReceta({super.key});

  @override
  State<NuevaReceta> createState() => _NuevaRecetaState();
}

class _NuevaRecetaState extends State<NuevaReceta> {
  Dificultad _dificultad = Dificultad.facil;
  double _minutos = 30;
  bool _vegetariana = false;
  final Set<String> _alergenos = {};
  String? _categoria;

  static const List<String> _todosAlergenos = ['Gluten', 'Lácteos', 'Huevo', 'Frutos secos'];

  @override
  Widget build(BuildContext context) {
    // Colores y estilos de texto: siempre del tema, nunca escritos a mano.
    final ColorScheme colores = Theme.of(context).colorScheme;
    final TextTheme textos = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Nueva receta')),
      body: ListView(
        padding: const EdgeInsets.all(16), // rejilla de 8 dp: 16 = 2 × 8
        children: [
          Text('Datos básicos', style: textos.titleMedium),
          const SizedBox(height: 8),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Nombre de la receta',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          // Una opción de una lista larga: menú desplegable.
          DropdownMenu<String>(
            label: const Text('Categoría'),
            expandedInsets: EdgeInsets.zero,
            onSelected: (valor) => setState(() => _categoria = valor),
            dropdownMenuEntries: const [
              DropdownMenuEntry(value: 'entrante', label: 'Entrante'),
              DropdownMenuEntry(value: 'principal', label: 'Plato principal'),
              DropdownMenuEntry(value: 'postre', label: 'Postre'),
              DropdownMenuEntry(value: 'bebida', label: 'Bebida'),
            ],
          ),
          const SizedBox(height: 24),
          Text('Dificultad', style: textos.titleMedium),
          const SizedBox(height: 8),
          // Una opción entre 2 y 5, todas a la vista: botón segmentado.
          SegmentedButton<Dificultad>(
            segments: const [
              ButtonSegment(value: Dificultad.facil, label: Text('Fácil')),
              ButtonSegment(value: Dificultad.media, label: Text('Media')),
              ButtonSegment(value: Dificultad.dificil, label: Text('Difícil')),
            ],
            selected: {_dificultad},
            onSelectionChanged: (s) => setState(() => _dificultad = s.first),
          ),
          const SizedBox(height: 24),
          Text('Tiempo: ${_minutos.round()} min', style: textos.titleMedium),
          // Un valor dentro de un rango, sin necesitar precisión: deslizador.
          Slider(
            value: _minutos,
            min: 5,
            max: 120,
            divisions: 23,
            label: '${_minutos.round()} min',
            onChanged: (v) => setState(() => _minutos = v),
          ),
          // Activar o desactivar algo con efecto inmediato: interruptor.
          SwitchListTile(
            title: const Text('Vegetariana'),
            value: _vegetariana,
            onChanged: (v) => setState(() => _vegetariana = v),
          ),
          const SizedBox(height: 8),
          Text('Alérgenos', style: textos.titleMedium),
          const SizedBox(height: 8),
          // Varias opciones a la vez, cortas: chips de filtro.
          Wrap(
            spacing: 8,
            children: [
              for (final a in _todosAlergenos)
                FilterChip(
                  label: Text(a),
                  selected: _alergenos.contains(a),
                  onSelected: (sel) => setState(() {
                    sel ? _alergenos.add(a) : _alergenos.remove(a);
                  }),
                ),
            ],
          ),
          const SizedBox(height: 24),
          // Un recuadro informativo con los roles de color del tema.
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colores.secondaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: colores.onSecondaryContainer),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _categoria == null
                        ? 'Elige una categoría para poder guardar.'
                        : 'Todo listo para guardar.',
                    style: textos.bodyMedium?.copyWith(color: colores.onSecondaryContainer),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(onPressed: () {}, child: const Text('Cancelar')),
              const SizedBox(width: 8),
              FilledButton.icon(
                onPressed: _categoria == null ? null : () {},
                icon: const Icon(Icons.save_outlined),
                label: const Text('Guardar receta'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

//* Mejoras:
/*
- La AppBar naranja Colors.orange con texto blanco: contraste de 2,16:1. No cumple.
- La etiqueta «Dificultad» en gris y a 11: es pequeña y poco contrastada.
- Dos casillas para una opción única: se pueden marcar «Fácil» y «Difícil» a la vez.
- Un botón rojo que dice «OK»: el rojo significa peligro y «OK» no dice qué hace; además, el texto es diminuto.
- Todos los colores están escritos a mano: en modo oscuro no cambian.
- No hay márgenes: el texto toca los bordes de la pantalla.
*/

//* Codigo original:
/*
import 'package:material_ui/material_ui.dart';

void main() => runApp(const MaterialApp(home: NuevaRecetaAntes()));

// ❌ ANTES: colores y tamaños escritos a mano en cada widget.
class NuevaRecetaAntes extends StatefulWidget {
  const NuevaRecetaAntes({super.key});

  @override
  State<NuevaRecetaAntes> createState() => _NuevaRecetaAntesState();
}

class _NuevaRecetaAntesState extends State<NuevaRecetaAntes> {
  bool _facil = true;
  bool _dificil = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text('Nueva receta', style: TextStyle(color: Colors.white)),
      ),
      body: Column(
        children: [
          const Text('Dificultad', style: TextStyle(fontSize: 11, color: Colors.grey)),
          // Dos casillas para una opción que es única: se pueden marcar las dos.
          CheckboxListTile(
            title: const Text('Fácil'),
            value: _facil,
            onChanged: (v) => setState(() => _facil = v!),
          ),
          CheckboxListTile(
            title: const Text('Difícil'),
            value: _dificil,
            onChanged: (v) => setState(() => _dificil = v!),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {},
            child: const Text('OK', style: TextStyle(fontSize: 10)),
          ),
        ],
      ),
    );
  }
}
*/