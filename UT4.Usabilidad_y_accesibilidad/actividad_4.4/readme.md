
🎨 4.4 Aspecto visual: color, tipografía, iconos y controles (RA4 CEe, CEf, CEg)
Requisitos de finalización
UT 4 · Usabilidad y accesibilidad · RA4 CEe · CEf · CEg
🎨 4.4 Aspecto visual
Color, tipografía, iconos y controles
RA4. Diseña interfaces gráficas identificando y aplicando criterios de usabilidad y accesibilidad.
CE e) Se han distribuido adecuadamente los controles en la interfaz de usuario.
CE f) Se ha utilizado el tipo de control más apropiado en cada caso.
CE g) Se ha diseñado el aspecto de la interfaz de usuario (colores y fuentes entre otros) atendiendo a su legibilidad.

En el 4.3 dibujaste los wireframes de tu app mejorada: ya sabes qué hay en cada pantalla y dónde. Ahora toca decidir cómo se ve: los colores, los tipos de letra, los iconos y qué control usar para cada dato. Con eso pasarás del wireframe al mockup. Verás qué dice Material Design 3 y cómo se hace en Flutter con un tema, para que el aspecto sea el mismo en todas las pantallas sin repetir código.
1. Del wireframe al mockup

El aspecto visual no es solo «que quede bonito». Sirve para que la app se lea bien y se entienda a la primera. Al pasar del wireframe al mockup decides cuatro cosas:
Decisión 	Pregunta que responde 	Heurística o criterio del 4.1
Color 	¿Se ve qué es importante? ¿Se lee el texto sobre su fondo? 	Contraste de WCAG; H8, diseño estético y minimalista
Tipografía 	¿Se distingue un título de un texto normal? ¿Se lee sin esfuerzo? 	Texto que se puede agrandar hasta el 200 %
Iconos 	¿Se entiende qué hace cada botón sin leer un manual? 	H2, relación con el mundo real; H6, reconocer mejor que recordar
Controles 	¿El control deja elegir justo lo que hace falta, ni más ni menos? 	H5, prevención de errores

En Flutter, todo esto se decide una sola vez en el tema (ThemeData), que se pasa a MaterialApp. Los widgets toman de ahí sus colores y sus estilos de texto. Si mañana cambias el color de la app, cambias una línea.
2. El color en Material Design 3

Material 3 no te pide elegir 20 colores a mano. Eliges un color semilla (en inglés, seed color) y el sistema calcula una paleta completa que ya cumple el contraste. A cada color de la paleta le da un rol: un nombre que dice para qué se usa.

MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFB5541C)),
  ),
  ...
)

Estos son algunos roles que calcula Flutter a partir del naranja teja #B5541C (los valores son los reales, sacados de la app de ejemplo):
primary / onPrimary
#8D4D2C · texto #FFFFFF
Botón relleno, FAB, elemento activo.
primaryContainer
#FFDBCC · texto #703717
Fondo suave de algo destacado.
secondaryContainer
#FFDBCC · texto #5C4033
Botón tonal, chip elegido, avisos.
surface / onSurface
#FFF8F6 · texto #221A16
Fondo de pantallas y tarjetas; el texto normal.
error / onError
#BA1A1A · texto #FFFFFF
Errores y acciones destructivas.

    Cada rol de fondo tiene su pareja «on» («sobre»): onPrimary es el color del texto y los iconos que van sobre primary. Si respetas las parejas, el contraste está garantizado.
    Los roles container («contenedor») son versiones más suaves, para fondos que destacan sin gritar.
    surface («superficie») es el fondo de las pantallas, las tarjetas y los menús.
    Hay más roles (tertiary, outline, surfaceContainerHighest…). Todos están en Theme.of(context).colorScheme.

Modo oscuro

Muchos usuarios tienen el móvil en modo oscuro (en inglés, dark mode): fondo oscuro y texto claro. Cansa menos la vista de noche y gasta menos batería en pantallas OLED. Con el mismo color semilla y brightness: Brightness.dark, Flutter calcula la paleta oscura:
primary / onPrimary
#FFB693 · texto #542104
Botón relleno, FAB, elemento activo.
primaryContainer
#703717 · texto #FFDBCC
Fondo suave de algo destacado.
secondaryContainer
#5C4033 · texto #FFDBCC
Botón tonal, chip elegido, avisos.
surface / onSurface
#1A120E · texto #F0DFD8
Fondo de pantallas y tarjetas; el texto normal.
error / onError
#FFB4AB · texto #690005
Errores y acciones destructivas.

Para que la app siga al móvil, da los dos temas y pon themeMode: ThemeMode.system. Por eso nunca escribas un color fijo (Colors.white, Color(0xFF...)) en un widget: en modo oscuro se quedaría igual y podría no verse.
Reglas para usar el color

    Pocos colores: el color semilla y su paleta. Un color fuerte llama la atención, así que resérvalo para lo importante (la acción principal).
    El color tiene significado: rojo (error) para errores y borrar; no lo uses para decorar.
    No dependas solo del color (4.1): un campo con error va en rojo y con un mensaje; el destino activo de la barra tiene otro color y el icono relleno.
    Comprueba que se distinguen con daltonismo: la combinación rojo-verde es la que más problemas da.

3. Contraste y legibilidad

En el 4.1 viste que WCAG pide un contraste mínimo entre el texto y su fondo. El contraste se mide con una proporción que va de 1:1 (mismo color, no se ve nada) a 21:1 (negro sobre blanco).
Qué 	Nivel AA (el que se exige) 	Nivel AAA
Texto normal 	4,5:1 	7:1
Texto grande (desde 24 px, o 18,7 px en negrita) 	3:1 	4,5:1
Iconos y bordes de controles (por ejemplo, el borde de un campo de texto) 	3:1 	—

Algunos ejemplos reales:
Combinación 	Muestra 	Contraste 	¿Cumple AA en texto normal?
Blanco sobre naranja #FF9800 	Guardar 	2,16:1 	❌ No
Gris #9E9E9E sobre blanco 	Ingredientes 	2,68:1 	❌ No
Gris #757575 sobre blanco 	Ingredientes 	4,61:1 	✅ Sí, por poco
Blanco sobre naranja teja #B5541C 	Guardar 	4,94:1 	✅ Sí

Para medirlo, usa el WebAIM Contrast Checker (lo usaste en el validador AA del 4.1). Además del contraste, la legibilidad depende de:

    El tamaño: el texto normal de una app, al menos 14 sp; lo ideal, 16 sp.
    La longitud de las líneas: en tabletas y escritorio, un párrafo no debería pasar de unos 80 caracteres por línea.
    No escribir párrafos en mayúsculas ni en cursiva: se leen más despacio.
    No poner texto encima de una foto sin una capa oscura o clara que asegure el contraste.

4. Tipografía

La tipografía es la elección y el uso de los tipos de letra. Material 3 define una escala tipográfica (en inglés, type scale): 15 estilos con nombre, en 5 grupos (display, headline, title, body y label) y 3 tamaños cada uno (Large, Medium, Small). En Flutter están en Theme.of(context).textTheme.
Estilo (TextTheme) 	Tamaño (sp) 	Grosor 	Para qué (así se ve)
displayLarge 	57 	400 	Números grandes
headlineMedium 	28 	400 	Título de pantalla
titleLarge 	22 	400 	Título de la AppBar
titleMedium 	16 	500 	Título de un grupo
bodyLarge 	16 	400 	Texto normal
bodyMedium 	14 	400 	Texto secundario
labelLarge 	14 	500 	Texto de los botones
labelSmall 	11 	500 	Etiquetas muy cortas

Los tamaños se miden en sp (scale-independent pixels, píxeles independientes de la escala): son como los dp del 4.1, pero además crecen si el usuario sube el tamaño de letra en los ajustes del móvil. Flutter lo hace solo: un fontSize: 16 crece con los ajustes.

// ✅ Con el estilo del tema
Text('Datos básicos', style: Theme.of(context).textTheme.titleMedium)

// ❌ A mano: no sigue el tema y cada pantalla acaba con un tamaño distinto
Text('Datos básicos', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold))

    Una o dos familias de letra como mucho. Flutter usa Roboto en Android y San Francisco en iOS. Si quieres otra, se pone en ThemeData(fontFamily: ...) (o con el paquete google_fonts).
    La jerarquía se marca con el tamaño y el grosor, no con colores ni subrayados (el subrayado parece un enlace).
    No pongas un tamaño máximo a la letra ni uses textScaler: TextScaler.noScaling para que «no se descuadre»: deja que crezca y diseña para que quepa (con Expanded, Wrap o ListView). Lo verás a fondo en el 4.5.

5. Iconos

Un icono es un dibujo pequeño que representa una acción o un concepto. Flutter trae los Material Icons (Icons.search, Icons.delete_outline…). Su versión nueva se llama Material Symbols y tiene tres estilos: outlined (de contorno), rounded (redondeado) y sharp (con esquinas).
Situación 	Qué hacer 	Ejemplo
Icono universal, que todo el mundo conoce 	Puede ir solo, pero con tooltip (texto que aparece al mantenerlo pulsado y que lee el lector de pantalla). 	🔍 Buscar, ✏️ Editar, 🗑️ Borrar, ⋮ Más
Icono menos conocido o propio de tu app 	Siempre con texto al lado o debajo. 	«🥄 Raciones», «⏱️ Temporizador»
Destinos de la barra de navegación 	Siempre icono y texto; el activo, con el icono relleno. 	Icons.book_outlined → Icons.book
Botón principal 	Texto siempre; el icono es opcional y ayuda a reconocerlo. 	FilledButton.icon «💾 Guardar receta»

    Usa un solo estilo de iconos en toda la app (todos de contorno, o todos redondeados).
    El mismo icono significa siempre lo mismo: si el lápiz es «Editar», no lo uses también para «Escribir nota» (H4, consistencia).
    El color del icono sale del tema (onSurface, onPrimary…) y necesita un contraste de al menos 3:1.

6. Elegir el control adecuado

Un control (en inglés, control o input) es un elemento que el usuario toca para dar un dato o una orden. Elegir bien el control evita errores: si solo hay tres dificultades posibles, no le dejes escribir lo que quiera. Esta tabla resume cuál usar en cada caso:
Qué tiene que hacer el usuario 	Control 	Widget de Flutter 	Ejemplo
Activar o desactivar algo, con efecto inmediato 	Interruptor 	Switch o SwitchListTile 	Modo oscuro, notificaciones
Marcar varias opciones de una lista, o aceptar algo 	Casilla de verificación 	Checkbox o CheckboxListTile 	Acepto las condiciones; ingredientes que tengo
Elegir una sola opción entre pocas (2 a 5), viéndolas todas 	Botón segmentado o botones de opción 	SegmentedButton, RadioListTile 	Fácil · Media · Difícil
Elegir una opción de una lista larga 	Menú desplegable 	DropdownMenu 	Categoría, provincia
Elegir varias opciones cortas, como filtros 	Chips de filtro 	FilterChip 	Sin gluten, sin lactosa
Un número en un rango, sin necesitar precisión 	Deslizador 	Slider 	Tiempo de 5 a 120 min, volumen
Un número pequeño y exacto 	Botones − y ＋ con el valor en medio 	IconButton + Text 	Raciones: − 4 ＋
Una fecha o una hora 	Selector de fecha u hora 	showDatePicker, showTimePicker 	Día de la reserva
Un texto libre 	Campo de texto 	TextField con keyboardType adecuado 	Nombre, correo (TextInputType.emailAddress)
⚠️ Dos errores típicos: usar casillas para una opción que es única (el usuario puede marcar «Fácil» y «Difícil» a la vez) y pedir con un campo de texto algo que tiene pocas respuestas posibles (cada uno lo escribe de una forma).

Y unas pautas para todos los controles:

    Cada control tiene una etiqueta visible que dice qué dato pide (labelText, title). El texto de ejemplo (hintText) no sustituye a la etiqueta: desaparece al escribir.
    Pon un valor por defecto razonable cuando lo haya (30 minutos, 4 raciones): el usuario escribe menos.
    Un control que no se puede usar todavía se muestra desactivado (onPressed: null) y se explica por qué, como el botón «Guardar receta» del ejemplo.
    En un campo de texto, elige el teclado adecuado: numérico para números, con @ para correos.

7. Espaciado y alineación

El 4.3 ya te dio las pautas para distribuir los controles (agrupar, ordenar, alinear). Con el aspecto visual se afinan con dos medidas:

    Rejilla de 8 dp: todos los márgenes y separaciones son múltiplos de 8 (o de 4 en detalles pequeños). Margen de pantalla de 16 dp; separación entre controles de un grupo, 8 dp; entre grupos, 24 dp. Así todo queda alineado sin pensar.
    Área táctil de 48 × 48 dp (4.1), aunque el dibujo del control sea más pequeño. Los widgets de Material ya la respetan; si haces un botón propio con GestureDetector, tienes que dársela tú.

El espacio en blanco también comunica: separa grupos sin necesidad de líneas ni recuadros (H8, diseño estético y minimalista).
8. Un ejemplo en Flutter: antes y después

Esta es la pantalla «Nueva receta» antes de pensar en el aspecto. Compila y funciona, pero tiene varios problemas. ¿Los encuentras?

import 'package:flutter/material.dart';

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

    La AppBar naranja Colors.orange con texto blanco: contraste de 2,16:1. No cumple.
    La etiqueta «Dificultad» en gris y a 11: es pequeña y poco contrastada.
    Dos casillas para una opción única: se pueden marcar «Fácil» y «Difícil» a la vez.
    Un botón rojo que dice «OK»: el rojo significa peligro y «OK» no dice qué hace; además, el texto es diminuto.
    Todos los colores están escritos a mano: en modo oscuro no cambian.
    No hay márgenes: el texto toca los bordes de la pantalla.

Y esta es la versión después, con un tema propio y el control adecuado para cada dato. Pruébala en DartPad (pulsa Run) o sustituye lib/main.dart de un proyecto y ejecútalo con flutter run -d chrome. Cambia el modo oscuro de tu ordenador o móvil y verás cómo cambia sola.

import 'package:flutter/material.dart';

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
          brightness: Brightness.dark,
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

Decisión de diseño 	Dónde está en el código 	Por qué
Un color semilla y dos temas 	ColorScheme.fromSeed en theme y darkTheme 	Paleta completa con contraste; modo claro y oscuro sin repetir código.
Colores por rol 	colores.secondaryContainer y colores.onSecondaryContainer 	Pareja fondo / texto con contraste garantizado en los dos modos.
Estilos de la escala tipográfica 	textos.titleMedium, textos.bodyMedium 	Jerarquía clara e igual en todas las pantallas.
Una opción entre tres 	SegmentedButton 	Se ven todas y solo se puede elegir una (prevención de errores).
Una opción de una lista 	DropdownMenu 	El usuario reconoce la categoría en vez de escribirla.
Un número en un rango 	Slider con divisions y label 	Va de 5 en 5 minutos y muestra el valor mientras se arrastra.
Sí o no, inmediato 	SwitchListTile 	Toda la fila es táctil, no solo el interruptor.
Varias opciones cortas 	FilterChip dentro de un Wrap 	Si no caben en una línea, pasan a la siguiente.
Espaciado de la rejilla 	EdgeInsets.all(16), SizedBox(height: 8) y 24 	Múltiplos de 8: grupos separados y alineados.
Botón principal desactivado 	onPressed: _categoria == null ? null : () {} 	No deja guardar sin categoría, y el recuadro explica por qué.
⚠️ Desde Flutter 3.50, import 'package:flutter/material.dart'; está marcado como obsoleto porque Material pasa a un paquete aparte, material_ui. El código sigue compilando (solo sale un aviso). Para usar la forma nueva: flutter pub add material_ui y cambia la primera línea por import 'package:material_ui/material_ui.dart';.
9. Actividad en clase: el mockup de tu app

Trabaja sobre los wireframes del 4.3. Se puede hacer en papel con lápices de colores, o en Penpot o Figma si hay ordenador. No hace falta móvil.

    Color (10 min). Elige el color semilla de tu app. Pruébalo en el Material Theme Builder (una web de Google que calcula la paleta de Material 3 a partir de un color) y apunta los colores de primary, onPrimary, surface y error, en claro y en oscuro.
    Contraste (5 min). Comprueba con el WebAIM Contrast Checker tres combinaciones de texto y fondo de tu diseño. Si alguna no llega a 4,5:1, cámbiala.
    Tipografía e iconos (10 min). En cada wireframe, escribe al lado de cada texto su estilo (titleLarge, bodyMedium…) y elige los iconos. Decide cuáles van solos (con tooltip) y cuáles con texto.
    Controles (10 min). Haz una lista de todos los datos que pide tu app y, con la tabla del punto 6, elige el control de cada uno.
    Revisión en pareja (10 min). Cambia tu mockup con un compañero y revisadlo con la tabla de abajo. Corrige lo que te diga.

Rellena esta tabla con los datos que pide tu app:
Dato que pide la app 	Respuestas posibles 	Control elegido 	Por qué
Dificultad de la receta 	3 (Fácil, Media, Difícil) 	SegmentedButton 	Una sola opción entre pocas, todas a la vista.
Avisarme cuando acabe el temporizador 	Sí o no 	SwitchListTile 	Se activa o desactiva al momento.
… 	… 	… 	…

En el 4.5 convertirás este mockup en código accesible: lector de pantalla, textos grandes y navegación con teclado.
10. Errores frecuentes
Lo que pasa 	Por qué 	Cómo se arregla
«En modo oscuro no se ve el texto.» 	Hay colores escritos a mano (Colors.black, Color(0xFF...)) que no cambian con el tema. 	Usa los roles de Theme.of(context).colorScheme y da un darkTheme.
«El texto del botón casi no se lee.» 	El color del texto y el del fondo no cumplen 4,5:1 (por ejemplo, blanco sobre naranja claro). 	Usa la pareja de roles (primary y onPrimary) o compruébalo con WebAIM y oscurece el fondo.
«Con la letra grande se corta todo.» 	Alturas fijas (SizedBox(height: 40)) o Row sin Expanded, o se ha bloqueado el tamaño de letra. 	Deja crecer el texto: Expanded, Wrap o ListView, y nunca TextScaler.noScaling.
«Cada pantalla tiene un tamaño de título distinto.» 	Se escriben TextStyle(fontSize: …) a mano en cada pantalla. 	Usa los estilos de Theme.of(context).textTheme.
«He marcado Fácil y Difícil a la vez.» 	Se han usado Checkbox para una opción única. 	Usa SegmentedButton o RadioListTile.
«Cada uno escribe la categoría de una forma.» 	Se pide con un TextField algo que tiene pocas respuestas posibles. 	Usa DropdownMenu o SegmentedButton.
«No sé qué hace este icono.» 	Icono poco conocido, sin texto ni tooltip. 	Añade texto al lado o, si es universal, un tooltip.
«El campo con error solo se pone rojo.» 	Se depende solo del color. 	Añade un mensaje con errorText en el InputDecoration.

📚 Para saber más:

    Color roles (roles de color) (Material Design 3, en inglés)
    Type scale (escala tipográfica) (Material Design 3, en inglés)
    Material Theme Builder (Google, en inglés)
    WebAIM Contrast Checker (en inglés)
    Use themes to share colors and font styles (documentación oficial de Flutter, en inglés)

