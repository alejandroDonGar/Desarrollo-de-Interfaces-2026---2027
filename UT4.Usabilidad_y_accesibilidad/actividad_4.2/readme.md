
🧰 4.2 Widgets para aplicar las heurísticas (RA4 · CE f, h)
Requisitos de finalización
UT 4 · Usabilidad y accesibilidad · RA4
🧰 Widgets para aplicar las heurísticas
Progreso, temporizadores, diálogos, deshacer y formularios

Las heurísticas de Nielsen dicen qué tiene que cumplir una app usable. Aquí verás con qué widgets de Flutter se consiguen. Son widgets que no has usado todavía y que necesitarás en las actividades de heurísticas.
Heurística 	Qué pide 	Widgets de esta página
1. Visibilidad del estado del sistema 	Que el usuario sepa qué pasa y cuánto falta. 	CircularProgressIndicator, LinearProgressIndicator, Timer.periodic
5. Prevención de errores 	Que el error no llegue a ocurrir. 	Botón desactivado (onPressed: null), AlertDialog, validator
6. Reconocer antes que recordar 	Elegir de una lista en vez de escribir de memoria. 	DropdownButtonFormField, Slider
3 y 9. Control y libertad · Recuperarse de los errores 	Poder deshacer y entender qué ha ido mal. 	SnackBarAction, mensajes de validator

Cómo probar los ejemplos. Copia el código en DartPad y pulsa Run, o sustituye lib/main.dart de un proyecto y ejecuta flutter run -d chrome. Cada ejemplo es una app completa.
1. Indicadores de progreso (heurística 1)

Cuando la app tarda, el usuario tiene que ver que está trabajando. Flutter tiene dos indicadores: el circular (CircularProgressIndicator) y la barra (LinearProgressIndicator). Los dos funcionan de dos formas:
Forma 	Cómo se escribe 	Qué dice al usuario 	Cuándo usarla
Indeterminado 	CircularProgressIndicator() (sin value) 	«Espera». Gira sin parar. 	No sabes cuánto falta (cargar datos de internet).
Determinado 	CircularProgressIndicator(value: 0.4) 	«Llevo el 40 %». Se llena poco a poco. 	Sabes cuánto falta (pasos, archivos, segundos).

value va de 0.0 (nada) a 1.0 (completo). Si tienes 3 de 5 pasos hechos, value es 3 / 5, es decir, 0.6.

import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: Subida()));

class Subida extends StatefulWidget {
  const Subida({super.key});

  @override
  State<Subida> createState() => _SubidaState();
}

class _SubidaState extends State<Subida> {
  double _progreso = 0; // de 0.0 (nada) a 1.0 (todo)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Subir fotos')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Indeterminado: sin value, gira sin parar. Solo dice «espera».
            const CircularProgressIndicator(),
            const SizedBox(height: 24),
            // Determinado: con value, dice cuánto falta.
            // Solo se ven cuando ya se ha subido algo: if + ...[ ].
            if (_progreso > 0) ...[
              CircularProgressIndicator(value: _progreso),
              const SizedBox(height: 16),
              LinearProgressIndicator(value: _progreso),
              const SizedBox(height: 16),
              Text('${(_progreso * 100).round()} %'),
            ],
            ElevatedButton(
              onPressed: () => setState(
                () => _progreso = (_progreso + 0.1).clamp(0.0, 1.0),
              ),
              child: const Text('Subir una foto más'),
            ),
          ],
        ),
      ),
    );
  }
}

Mostrar varios widgets solo a veces: if y ...[ ]

Dentro de una lista de children puedes poner un if sin llaves: el widget que va detrás solo se añade a la lista si la condición se cumple. Si son varios widgets, se meten en una lista [ ] y se ponen tres puntos delante: ... es el operador de propagación (en inglés, spread operator), que saca los elementos de esa lista y los pone sueltos en children.

Column(
  children: [
    if (_progreso > 0) const Icon(Icons.upload), // un widget: if sin más
    if (_progreso > 0) ...[                      // varios widgets: if + ...[ ]
      CircularProgressIndicator(value: _progreso),
      Text('${(_progreso * 100).round()} %'),
    ],
    const Text('Subir fotos'),                   // este se ve siempre
  ],
)

Sin los tres puntos, if (...) [ ... ] metería una lista dentro de la lista y daría error: children espera widgets, no listas. Con if (...) ...[ ] es como si hubieras escrito el mismo if delante de cada widget.
⚠️ Si sabes cuánto falta, usa el determinado: un círculo que gira sin parar durante un minuto pone nervioso a cualquiera. Y acompáñalo de un texto («40 %», «3 de 5»): no todo el mundo interpreta bien un círculo.
2. Hacer algo cada cierto tiempo: Timer.periodic y dispose

Un Timer.periodic (temporizador periódico) ejecuta una función cada cierto tiempo, hasta que lo cancelas. Está en dart:async, así que hay que importarlo. Sirve para simular una tarea larga (una descarga, una receta por pasos) o para un cronómetro.

_timer = Timer.periodic(const Duration(seconds: 1), (timer) {
  setState(() => _segundos++); // esto se ejecuta cada segundo
  if (_segundos == 10) timer.cancel(); // para el temporizador
});

¿Para qué sirve dispose()?

Un State tiene un ciclo de vida: nace, se dibuja muchas veces y, al final, desaparece (por ejemplo, cuando vuelves a la pantalla anterior). Justo antes de desaparecer, Flutter llama a su método dispose() («deshacerse de»).

    El temporizador no se para solo cuando la pantalla desaparece: sigue llamando a setState sobre un estado que ya no existe, y la app da un error.
    Por eso, en dispose() se apaga todo lo que sigue funcionando por su cuenta: _timer?.cancel().
    Lo mismo pasa con un TextEditingController: se libera con _controlador.dispose().
    Al final de dispose() siempre va super.dispose().

import 'dart:async';

import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: Cronometro()));

class Cronometro extends StatefulWidget {
  const Cronometro({super.key});

  @override
  State<Cronometro> createState() => _CronometroState();
}

class _CronometroState extends State<Cronometro> {
  int _segundos = 0;
  Timer? _timer; // ? porque al principio no hay ningún temporizador

  void _arrancar() {
    // Ejecuta la función cada segundo, hasta que se cancele.
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => _segundos++);
      if (_segundos == 10) timer.cancel(); // se para solo a los 10 s
    });
  }

  // Flutter llama a dispose() cuando el widget desaparece de la pantalla.
  // Si no cancelamos el temporizador, seguiría llamando a setState
  // sobre un estado que ya no existe y la app daría un error.
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cronómetro')),
      body: Center(
        child: Text('$_segundos s', style: const TextStyle(fontSize: 48)),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _arrancar,
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}

Timer? _timer lleva ? porque al principio no hay temporizador: vale null hasta que alguien pulsa el botón y se ejecuta _arrancar(). Imagina que el usuario entra en la pantalla y sale sin pulsar nunca el botón: Flutter llama igualmente a dispose(), pero el temporizador no se llegó a crear. Con _timer.cancel() la app daría un error, porque no se puede llamar a un método de null. Con _timer?.cancel(), el ?. comprueba primero: si hay temporizador, lo cancela; si es null, no hace nada.
3. Desactivar un botón (heurística 5)

La mejor forma de evitar un error es que no se pueda cometer. Si onPressed vale null, el botón se ve gris y no responde. Así el usuario ve que la acción existe, pero que ahora no se puede usar.

onPressed: cargando ? null : _guardar, // null = desactivado

import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: Entradas()));

class Entradas extends StatefulWidget {
  const Entradas({super.key});

  @override
  State<Entradas> createState() => _EntradasState();
}

class _EntradasState extends State<Entradas> {
  int _entradas = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Entradas de cine')),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Con 0 entradas no se puede restar: onPressed es null y el
            // botón se ve gris. Así el error ni siquiera es posible.
            ElevatedButton(
              onPressed: _entradas == 0 ? null : () => setState(() => _entradas--),
              child: const Text('−'),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text('$_entradas', style: const TextStyle(fontSize: 32)),
            ),
            ElevatedButton(
              onPressed: _entradas == 6 ? null : () => setState(() => _entradas++),
              child: const Text('+'),
            ),
          ],
        ),
      ),
    );
  }
}

4. Cuadros de diálogo: showDialog y AlertDialog (heurística 5)

Un cuadro de diálogo aparece encima de la pantalla y no deja seguir hasta que el usuario responde. Úsalo solo para decisiones importantes, como confirmar algo que no se puede deshacer. Hacen falta dos piezas:
Pieza 	Qué hace
showDialog(context: ..., builder: ...) 	Abre el cuadro. Devuelve un Future: con await esperas a que el usuario responda.
AlertDialog(title:, content:, actions:) 	El cuadro en sí: un título con la pregunta, un texto con la consecuencia y los botones.
Navigator.pop(context, valor) 	Cierra el cuadro y devuelve valor a quien hizo el await. Si el usuario toca fuera del cuadro, llega null.

import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: Editor()));

class Editor extends StatefulWidget {
  const Editor({super.key});

  @override
  State<Editor> createState() => _EditorState();
}

class _EditorState extends State<Editor> {
  String _mensaje = 'Tienes cambios sin guardar';

  Future<void> _preguntarSalir() async {
    // showDialog abre el cuadro y devuelve un Future: con await esperamos
    // a que el usuario pulse un botón. Lo que pase a Navigator.pop
    // es lo que recibimos aquí (true, false, o null si toca fuera).
    final salir = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('¿Salir sin guardar?'),
        content: const Text('Perderás los cambios de la nota.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Seguir editando'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Salir'),
          ),
        ],
      ),
    );
    setState(() => _mensaje = salir == true ? 'Has salido' : 'Sigues editando');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nota')),
      body: Center(child: Text(_mensaje)),
      floatingActionButton: FloatingActionButton(
        onPressed: _preguntarSalir,
        tooltip: 'Salir',
        child: const Icon(Icons.close),
      ),
    );
  }
}

    El título es una pregunta clara («¿Salir sin guardar?») y el texto dice qué pasará.
    Los botones dicen la acción («Salir», «Seguir editando»), no «Sí» y «No».
    showDialog<bool> indica que el cuadro devuelve un bool. Comprueba salir == true, porque también puede llegar null.

5. Deshacer con SnackBarAction (heurísticas 3 y 9)

Ya conoces el SnackBar: el aviso que sale abajo y desaparece solo. Si le añades una SnackBarAction, el aviso lleva un botón. El uso típico es Deshacer: el usuario se equivoca y lo arregla con un toque, sin cuadros de diálogo que le interrumpan.

import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: Cancion()));

class Cancion extends StatefulWidget {
  const Cancion({super.key});

  @override
  State<Cancion> createState() => _CancionState();
}

class _CancionState extends State<Cancion> {
  bool _favorita = true;

  void _quitarFavorita() {
    setState(() => _favorita = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Quitada de favoritas'),
        // Un botón dentro del SnackBar para deshacer lo que acabas de hacer.
        action: SnackBarAction(
          label: 'Deshacer',
          onPressed: () => setState(() => _favorita = true),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mi canción')),
      body: Center(
        child: IconButton(
          iconSize: 64,
          tooltip: 'Favorita',
          onPressed: _favorita ? _quitarFavorita : () => setState(() => _favorita = true),
          icon: Icon(_favorita ? Icons.favorite : Icons.favorite_border),
        ),
      ),
    );
  }
}

⚠️ Para deshacer, guarda antes lo que necesitas para volver atrás. Por ejemplo, si quitas un elemento de una lista, guarda su posición con indexOf antes de borrarlo, para devolverlo después con insert(posicion, elemento).
6. Formularios que avisan del error (heurísticas 5, 6 y 9)

Un formulario usable comprueba los datos antes de enviarlos y, si algo falla, dice qué falta y cómo arreglarlo, justo debajo del campo. En Flutter se hace con estas piezas:
Widget o propiedad 	Para qué sirve
Form(key: _formulario, child: ...) 	Agrupa los campos para validarlos todos a la vez.
GlobalKey<FormState>() 	Una llave para hablar con el Form desde fuera: _formulario.currentState!.validate().
TextFormField(validator: ...) 	Un TextField que sabe validarse. El validator devuelve el texto del error, o null si está bien.
validate() 	Ejecuta todos los validator, pinta los errores y devuelve true solo si no hay ninguno.
DropdownButtonFormField<T> 	Un desplegable dentro del formulario, con su validator. Se elige de una lista: no hay que recordar ni escribir (heurística 6).
Slider(divisions:, label:) 	divisions hace que solo se elijan valores enteros (de 16 a 30 son 14 saltos). label es la burbuja con el valor que sale al arrastrar.

import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: Registro()));

class Registro extends StatefulWidget {
  const Registro({super.key});

  @override
  State<Registro> createState() => _RegistroState();
}

class _RegistroState extends State<Registro> {
  // La llave nos deja hablar con el Form desde fuera: validate().
  final _formulario = GlobalKey<FormState>();
  final _correo = TextEditingController();
  String? _isla;
  double _edad = 18;

  void _enviar() {
    // validate() ejecuta todos los validator y pinta los errores.
    // Devuelve true solo si ninguno ha devuelto un mensaje.
    if (_formulario.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Hola, ${_correo.text} ($_isla)')),
      );
    }
  }

  @override
  void dispose() {
    _correo.dispose(); // el controlador también se libera
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro')),
      body: Form(
        key: _formulario,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // TextFormField = TextField que sabe validarse.
            TextFormField(
              controller: _correo,
              decoration: const InputDecoration(labelText: 'Correo'),
              // Devuelve el texto del error, o null si está bien.
              validator: (texto) => (texto == null || !texto.contains('@'))
                  ? 'Escribe un correo con @'
                  : null,
            ),
            const SizedBox(height: 16),
            // Desplegable: se elige de una lista, no hay que escribir.
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Isla'),
              items: const [
                DropdownMenuItem(value: 'Tenerife', child: Text('Tenerife')),
                DropdownMenuItem(value: 'Gran Canaria', child: Text('Gran Canaria')),
                DropdownMenuItem(value: 'La Palma', child: Text('La Palma')),
              ],
              onChanged: (valor) => setState(() => _isla = valor),
              validator: (valor) => valor == null ? 'Elige tu isla' : null,
            ),
            const SizedBox(height: 16),
            Text('Edad: ${_edad.round()} años'),
            Slider(
              value: _edad,
              min: 16,
              max: 30,
              divisions: 14, // (30 - 16) saltos: solo números enteros
              label: '${_edad.round()}', // burbuja que sale al arrastrar
              onChanged: (valor) => setState(() => _edad = valor),
            ),
            FilledButton(onPressed: _enviar, child: const Text('Enviar')),
          ],
        ),
      ),
    );
  }
}

    Los mensajes de error dicen cómo arreglarlo («Escribe un correo con @»), no solo que algo está mal («Error»).
    El TextEditingController se libera en dispose(), igual que el temporizador del punto 2.

7. Errores frecuentes
Lo que pasa 	Por qué 	Cómo se arregla
«El círculo gira y gira, pero no avanza.» 	Falta value: el indicador es indeterminado. 	Pon value: con un número de 0.0 a 1.0.
«El indicador se queda lleno al principio.» 	value es mayor que 1 (por ejemplo, 3 en vez de 3 / 5). 	Divide entre el total: hechos / total.
«setState() called after dispose()» 	El temporizador sigue funcionando después de salir de la pantalla. 	Cancélalo en dispose(): _timer?.cancel();.
«Undefined name Timer» 	Falta el import. 	Añade import 'dart:async'; al principio.
«El botón sigue funcionando aunque cargue.» 	onPressed nunca vale null. 	onPressed: cargando ? null : _accion.
«Borra aunque pulse Cancelar.» 	No se usa lo que devuelve showDialog. 	final ok = await showDialog<bool>(...) y borra solo si ok == true.
«Deshacer pone el elemento al final.» 	Se usa add en vez de insert. 	Guarda la posición antes de borrar y usa insert(posicion, elemento).
«No sale el mensaje de error.» 	Falta llamar a validate(), o el Form no tiene la key. 	Form(key: _formulario, ...) y en el botón _formulario.currentState!.validate().