
🧭 4.3 Estructura y navegación: wireframes, mockups, menús, barras y botones (RA4 CEc, CEd, CEe)
Requisitos de finalización
UT 4 · Usabilidad y accesibilidad · RA4 CEc · CEd · CEe
🧭 4.2 Estructura y navegación
Wireframes, mockups, menús, barras y botones
RA4. Diseña interfaces gráficas identificando y aplicando criterios de usabilidad y accesibilidad.
CE c) Se han creado diferentes tipos de menús cuya estructura y contenido siguen los estándares establecidos.
CE d) Se han distribuido las acciones en menús, barras de herramientas, botones de comando, entre otros, siguiendo un criterio coherente.
CE e) Se han distribuido adecuadamente los controles en la interfaz de usuario.

En el 4.1 hiciste una lista de 6 problemas de tu app. Muchos no se arreglan cambiando un color, sino la estructura: qué pantallas hay, cómo se pasa de una a otra y dónde están los menús y los botones. Aquí verás cómo decidir qué arreglar primero, cómo dibujar la estructura de una app antes de programarla y qué dicen las guías de Material Design 3 sobre la navegación, las barras, los menús y los botones. Al final rediseñarás tu app en papel, sin necesidad de móvil.
1. Primero, decide qué arreglar

No da tiempo a arreglarlo todo a la vez. Para decidir el orden, valora cada problema de tu lista con dos preguntas: ¿cuánto molesta al usuario? (gravedad) y ¿cuánto me cuesta arreglarlo? (esfuerzo).
  	Poco esfuerzo 	Mucho esfuerzo
Muy grave 	✅ Hazlo ya. Ejemplo: el botón de borrar no pide confirmación. 	📅 Planifícalo. Ejemplo: la app no tiene forma de volver al inicio.
Poco grave 	👍 Si te sobra tiempo. Ejemplo: un texto con una falta de ortografía. 	⏸️ Déjalo para más adelante. Ejemplo: rehacer todos los iconos.

Jakob Nielsen (el de las heurísticas del 4.1) propone una escala de gravedad de 0 a 4: 0 no es un problema, 1 es cosmético, 2 es menor, 3 es grave y 4 es una catástrofe que impide usar la app. Apunta el número junto a cada problema de tu lista.
2. La estructura de la app: el mapa de navegación

La arquitectura de la información es la forma de organizar el contenido y las funciones de una app: qué hay en cada pantalla y cómo se agrupa. Se dibuja con un mapa de navegación (también se llama mapa de pantallas): un esquema con una caja por pantalla y una flecha por cada forma de ir de una a otra.

              ┌──────────┐
              │  Inicio  │  ← la app se abre aquí
              └────┬─────┘
      ┌────────────┼─────────────┐   (barra de navegación inferior)
      ▼            ▼             ▼
 ┌─────────┐  ┌───────────┐  ┌────────┐
 │ Recetas │  │ Favoritas │  │ Perfil │
 └────┬────┘  └───────────┘  └───┬────┘
      ▼  (toque en una receta)    ▼  (menú ⋮ → Ajustes)
 ┌─────────┐                 ┌─────────┐
 │ Detalle │                 │ Ajustes │
 └─────────┘                 └─────────┘

Al dibujarlo, comprueba estas reglas:

    Pocos niveles: a lo más usado se llega en 1 o 2 toques desde el inicio. Si hacen falta 4, algo está mal agrupado.
    Siempre se puede volver: cada pantalla tiene salida (flecha atrás o barra de navegación). Es la heurística 3, control y libertad del usuario.
    Nombres del usuario: cada pantalla tiene un nombre que entiende el usuario («Favoritas», no «PantallaFav»). Heurística 2.
    Lo mismo, igual: si una acción aparece en varias pantallas, está en el mismo sitio en todas. Heurística 4, consistencia y estándares.

Además del mapa, piensa en el flujo de la tarea principal (en inglés, user flow, «flujo del usuario»): los pasos que da el usuario para hacer lo más importante de tu app. Por ejemplo: «abrir la app → pulsar ＋ → escribir el nombre → Guardar → ver el aviso "Receta guardada"». Cuenta los toques: cuantos menos, más eficiente (lo viste en el 4.1).
3. Wireframes, mockups y prototipos

Antes de programar, los diseñadores dibujan las pantallas. Según el detalle, el dibujo recibe un nombre distinto:

    Un wireframe (en inglés, «estructura de alambre»; en español, esquema o maqueta de baja fidelidad) es un dibujo de la pantalla en blanco y negro, con cajas y líneas. Solo dice qué hay y dónde.
    Un mockup (en inglés, «maqueta») es el diseño visual: colores, tipografía, iconos e imágenes reales. Es una imagen: no se puede pulsar.
    Un prototipo es una versión interactiva: se puede pulsar y pasar de pantalla, aunque por dentro no haga nada de verdad.

  	Wireframe 	Mockup 	Prototipo
Fidelidad 	Baja 	Alta en el aspecto 	Baja (en papel) o alta (en Figma o en Flutter)
Responde a 	¿Qué hay en cada pantalla y dónde? 	¿Cómo se ve? 	¿Cómo funciona? ¿Lo entiende el usuario?
Tiempo 	Minutos 	Horas 	De minutos (papel) a días
Herramientas 	Papel y lápiz, Excalidraw, Penpot o Figma 	Penpot, Figma 	Papel, Penpot, Figma… o directamente Flutter

Penpot es una herramienta de diseño libre y gratuita que funciona en el navegador; Figma es la más usada en las empresas y tiene plan gratuito para estudiantes; Excalidraw es una pizarra en línea para bocetos rápidos.

Este es el mismo diseño como wireframe (izquierda) y como mockup (derecha):
Título 🔍 ⋮
[ imagen ]
[ fila ] ›
[ fila ] ›
[ fila ] ›
＋ Acción
○ Uno  ○ Dos  ○ Tres
Recetas 🔍 ⋮
🥘 Plato del día
🍲 Papas arrugadas ›
🍲 Gofio escaldado ›
🍲 Bienmesabe ›
＋ Nueva receta
📖 Recetas ♡ Favoritas 👤 Perfil

    En el wireframe solo importa la distribución: barra arriba con título, buscar y menú; lista en el centro; acción principal abajo a la derecha; tres destinos abajo. Nadie discute colores todavía.
    En el mockup ya se deciden los colores, los textos reales y los iconos. Aquí se comprueba el contraste que viste en el 4.1.

⚠️ Empieza siempre por el papel: un wireframe se tira a la papelera sin pena, pero cambiar una estructura ya programada cuesta mucho más.
4. Patrones de navegación en Material Design 3

Un patrón de navegación es una forma estándar de moverse por una app. Si usas los patrones de Material Design 3 (la guía de diseño de Google que viste en el 4.1), el usuario sabe usar tu app sin aprender nada (heurística 4).
Patrón 	Cuándo usarlo 	Widget de Flutter
Barra de navegación inferior 	Entre 3 y 5 destinos principales, todos igual de importantes, en el móvil. Cada destino lleva icono y texto. 	NavigationBar con NavigationDestination
Raíl de navegación (en inglés, navigation rail) 	Lo mismo, pero en pantallas medianas o grandes (tableta, móvil en horizontal, escritorio): la barra pasa al lateral. 	NavigationRail
Cajón de navegación (en inglés, drawer): el menú lateral 	Más de 5 destinos, o destinos que se usan poco (Ajustes, Ayuda, Acerca de). Se abre con el icono ☰. 	NavigationDrawer en Scaffold.drawer
Pestañas (en inglés, tabs) 	Partes de una misma pantalla al mismo nivel (por ejemplo «Entrantes · Principales · Postres»). 	TabBar + TabBarView
Navegación en pila 	Entrar en un detalle y volver. Lo viste en la UT1. 	Navigator.push y Navigator.pop

Pantallas de distintos tamaños. Material 3 clasifica las pantallas por su anchura en clases de tamaño de ventana: compacta (menos de 600 dp, un móvil en vertical), mediana (de 600 a 839 dp, una tableta pequeña) y expandida (840 dp o más). Recuerda que un dp es un píxel independiente de la densidad (4.1). En compacta se recomienda la barra inferior; en mediana y expandida, el raíl o el cajón. En Flutter sabes la anchura con MediaQuery.sizeOf(context).width.
5. Barras y menús
La barra superior (AppBar)

La barra superior (en Flutter, AppBar, «barra de la app») dice dónde estás y da las acciones de esa pantalla. Tiene tres zonas:
Zona 	Qué va 	Propiedad de AppBar
Izquierda 	Flecha atrás (Flutter la pone sola si vienes de un push) o el icono ☰ del cajón. 	leading
Centro 	El título de la pantalla: corto y con el nombre que ve el usuario. 	title
Derecha 	Las acciones de esa pantalla, como iconos. Como mucho 2 o 3; las demás, dentro del menú ⋮. 	actions
Menús

Un menú muestra una lista de opciones que se cierra al elegir una. Material 3 recomienda:

    Menú de desbordamiento (en inglés, overflow menu, el icono ⋮): para las acciones que no caben en la barra. En Flutter, PopupMenuButton o MenuAnchor.
    Menú desplegable para elegir un valor de una lista (provincia, talla…): DropdownMenu. Es la heurística 6, reconocer mejor que recordar.
    Opciones cortas, con un verbo o un nombre claro («Ajustes», «Cerrar sesión»), y agrupadas por tema.
    Las opciones que no se pueden usar en ese momento se muestran desactivadas (enabled: false), no se esconden: así el usuario sabe que existen.

La barra inferior de acciones (BottomAppBar)

No confundas la barra de navegación (cambia de destino) con la barra inferior de acciones (BottomAppBar), que agrupa acciones de la pantalla actual abajo, donde llega el pulgar. Si usas NavigationBar, no pongas también una BottomAppBar.
Cuadros de diálogo y atajos de teclado

    Un cuadro de diálogo interrumpe al usuario: úsalo solo para decisiones importantes (confirmar un borrado) o datos imprescindibles. El título es una pregunta clara, el texto explica la consecuencia y los botones dicen la acción («Borrar», no «Sí»). En Flutter: AlertDialog con showDialog.
    En escritorio y web, los usuarios expertos usan atajos de teclado: Ctrl + S para guardar, Ctrl + F para buscar. Es la heurística 7, flexibilidad y eficiencia de uso. Flutter los admite con CallbackShortcuts, y los menús de MenuAnchor pueden mostrarlos junto a cada opción.

6. Botones: jerarquía y colocación

No todas las acciones son igual de importantes. Material 3 tiene botones con distinto peso visual para que se vea de un vistazo cuál es la acción principal:
Importancia 	Botón de Material 3 	Widget de Flutter 	Ejemplo
La acción más importante de la pantalla 	Botón flotante (FAB, Floating Action Button) 	FloatingActionButton o FloatingActionButton.extended 	＋ Nueva receta
Alta 	Botón relleno 	FilledButton 	Guardar, Empezar a cocinar
Media-alta 	Botón relleno tonal (color suave) 	FilledButton.tonal 	Añadir a la lista
Media 	Botón con borde 	OutlinedButton 	Compartir
Baja 	Botón de texto 	TextButton 	Cancelar, Ver más
Acción con icono conocido 	Botón de icono 	IconButton (con tooltip) 	🔍 Buscar, ♡ Favorito

    Un solo FAB por pantalla, y solo si hay una acción claramente principal.
    Un solo botón relleno por grupo: si todo es importante, nada lo es (heurística 8, diseño estético y minimalista).
    El texto del botón dice lo que hace, con un verbo: «Guardar receta» mejor que «Aceptar» u «OK».
    Acciones destructivas (borrar, cerrar sesión): lejos de la acción principal y con confirmación o deshacer (heurísticas 3 y 5).
    Coloca lo más usado en la zona del pulgar: la parte de abajo de la pantalla es la más fácil de alcanzar con una mano.
    Recuerda el 4.1: área táctil de al menos 48 × 48 dp y separación entre botones.

Distribuir los controles en la pantalla

Además de elegir el botón, hay que decidir dónde va cada control. Estas pautas sirven para cualquier pantalla:
Pauta 	Qué significa 	Ejemplo
Agrupar lo relacionado 	Lo que va junto se pone cerca y separado del resto (principio de proximidad). 	Nombre y apellidos juntos; «Guardar» y «Cancelar» juntos, al final del formulario.
Orden de lectura 	De arriba abajo y de izquierda a derecha, en el orden en que se rellena o se usa. 	Primero el correo, después la contraseña y al final «Entrar».
Alinear 	Los controles comparten bordes; nada queda «suelto». 	Todos los campos con el mismo ancho y el mismo margen izquierdo.
Espaciado regular 	Material 3 usa una rejilla de 8 dp: márgenes y separaciones de 8, 16 o 24. 	EdgeInsets.all(16), SizedBox(height: 8)
Mismo sitio siempre 	La acción principal ocupa la misma posición en todas las pantallas. 	El botón de confirmar siempre abajo, nunca cambiando de sitio.
7. Un ejemplo en Flutter

Esta app de recetas aplica todo lo anterior: barra de navegación con 3 destinos (icono y texto), AppBar con título, una acción visible y menú ⋮, un FAB solo en la pantalla donde tiene sentido, navegación en pila al detalle y jerarquía de botones con confirmación antes de borrar.

Para probarla no necesitas móvil ni instalar nada: copia el código en DartPad (el editor de Dart y Flutter en el navegador) y pulsa Run. También puedes sustituir lib/main.dart de un proyecto y ejecutarlo en Chrome con flutter run -d chrome.

import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: AppRecetas()));

// Estructura: 3 destinos principales en una NavigationBar.
class AppRecetas extends StatefulWidget {
  const AppRecetas({super.key});

  @override
  State<AppRecetas> createState() => _AppRecetasState();
}

class _AppRecetasState extends State<AppRecetas> {
  int _destino = 0;

  static const List<String> _titulos = ['Recetas', 'Favoritas', 'Perfil'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra superior: título + 1 acción visible + menú de desbordamiento.
      appBar: AppBar(
        title: Text(_titulos[_destino]),
        actions: [
          IconButton(
            onPressed: () {},
            tooltip: 'Buscar',
            icon: const Icon(Icons.search),
          ),
          PopupMenuButton<String>(
            tooltip: 'Más opciones',
            onSelected: (opcion) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Has elegido: $opcion')),
              );
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'Ajustes', child: Text('Ajustes')),
              PopupMenuItem(value: 'Ayuda', child: Text('Ayuda')),
            ],
          ),
        ],
      ),
      body: switch (_destino) {
        0 => const ListaRecetas(),
        1 => const Center(child: Text('Aún no tienes favoritas')),
        _ => const Center(child: Text('Tu perfil')),
      },
      // Acción principal de la pantalla: un solo FAB, y solo donde tiene sentido.
      floatingActionButton: _destino == 0
          ? FloatingActionButton.extended(
              onPressed: () {},
              icon: const Icon(Icons.add),
              label: const Text('Nueva receta'),
            )
          : null,
      // Navegación principal: barra inferior con icono y texto.
      bottomNavigationBar: NavigationBar(
        selectedIndex: _destino,
        onDestinationSelected: (i) => setState(() => _destino = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Recetas',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favoritas',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}

class ListaRecetas extends StatelessWidget {
  const ListaRecetas({super.key});

  static const List<String> _recetas = ['Papas arrugadas', 'Gofio escaldado', 'Bienmesabe'];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _recetas.length,
      itemBuilder: (context, i) => ListTile(
        leading: const Icon(Icons.restaurant),
        title: Text(_recetas[i]),
        trailing: const Icon(Icons.chevron_right),
        // Navegación en pila: entra en el detalle; la flecha atrás la pone el AppBar.
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetalleReceta(nombre: _recetas[i])),
        ),
      ),
    );
  }
}

class DetalleReceta extends StatelessWidget {
  const DetalleReceta({super.key, required this.nombre});

  final String nombre;

  Future<void> _confirmarBorrado(BuildContext context) async {
    final bool? borrar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('¿Borrar la receta?'),
        content: Text('Se borrará «$nombre». No se puede deshacer.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Borrar'),
          ),
        ],
      ),
    );
    if (borrar == true && context.mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(nombre)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Ingredientes y pasos de la receta…'),
            const Spacer(),
            // Jerarquía de botones: uno principal (relleno), uno secundario (borde)
            // y uno de baja importancia (texto) para la acción destructiva.
            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.play_arrow),
              label: const Text('Empezar a cocinar'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.share),
              label: const Text('Compartir'),
            ),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: () => _confirmarBorrado(context),
              icon: const Icon(Icons.delete_outline),
              label: const Text('Borrar receta'),
            ),
          ],
        ),
      ),
    );
  }
}

Decisión de diseño 	Dónde está en el código 	Por qué
3 destinos principales abajo 	NavigationBar con 3 NavigationDestination 	Entre 3 y 5 destinos del mismo nivel, al alcance del pulgar.
Icono relleno en el destino activo 	icon y selectedIcon 	El usuario ve dónde está (heurística 1), sin depender solo del color.
El título cambia con el destino 	Text(_titulos[_destino]) 	Dice en qué pantalla estás.
Una acción visible y el resto en ⋮ 	IconButton + PopupMenuButton 	Barra limpia: como mucho 2 o 3 acciones visibles.
FAB solo en Recetas 	_destino == 0 ? FloatingActionButton.extended(...) : null 	Crear una receta es la acción principal de esa pantalla, no de las otras.
Detalle en pila 	Navigator.push 	El AppBar del detalle pone solo la flecha atrás.
Botones de distinto peso 	FilledButton, OutlinedButton, TextButton 	Se ve cuál es la acción principal; borrar queda abajo y con poco peso.
Confirmación al borrar 	showDialog con AlertDialog 	Prevención de errores (heurística 5). El mensaje dice qué se borra.
⚠️ Desde Flutter 3.50, import 'package:flutter/material.dart'; está marcado como obsoleto porque Material pasa a un paquete aparte, material_ui. El código sigue compilando (solo sale un aviso). Para usar la forma nueva: flutter pub add material_ui y cambia la primera línea por import 'package:material_ui/material_ui.dart';.
8. Actividad en clase: rediseña tu app en papel

Esta actividad se hace sin ordenador ni móvil: solo necesitas folios, lápiz y un compañero. Trabaja sobre la misma app del 4.1.

    Prioriza (5 min). Pon a cada problema de tu lista su gravedad de 0 a 4 y su esfuerzo (poco o mucho). Marca los que vas a resolver con la nueva estructura.
    Mapa de navegación (10 min). Dibuja el mapa de tu app tal como está ahora. Después, el mapa mejorado. Comprueba las 4 reglas del punto 2.
    Wireframes (20 min). Dibuja en un folio (o en una tarjeta del tamaño de un móvil) cada pantalla del mapa mejorado. En cada una marca: el patrón de navegación, la barra superior con sus acciones, los menús y los botones con su jerarquía (escribe al lado FAB, Filled, Outlined o Text).
    Prueba con papel (15 min). Dale a un compañero una tarea («añade una receta y márcala como favorita»). Tú haces de «ordenador»: cuando toque con el dedo un botón dibujado, le pones delante el folio de la pantalla siguiente. No le ayudes ni le expliques nada: solo observa y apunta dónde duda o se equivoca.
    Corrige (5 min). Cambia los wireframes según lo que hayas visto. Después cambiad los papeles.

Guarda una foto de los wireframes y rellena esta tabla:
Pantalla 	Patrón de navegación 	Acciones en la barra superior y menú ⋮ 	Botón principal 	Problema del 4.1 que resuelve
Recetas 	Barra inferior (destino 1 de 3) 	🔍 Buscar · ⋮ Ajustes, Ayuda 	FAB «Nueva receta» 	Para crear una receta había que entrar en un menú (H7)
Detalle 	Pila (flecha atrás) 	Ninguna 	Filled «Empezar a cocinar» 	Borrar no pedía confirmación (H5)
… 	… 	… 	… 	…

Si hay ordenador, pero no móvil. Puedes hacer los wireframes en Excalidraw o Penpot y probar el ejemplo del punto 7 en DartPad. Nada de eso necesita instalar Flutter ni configurar un móvil.

Estos wireframes son el plano de tu app mejorada: en el 4.3 les darás el aspecto definitivo (colores, tipografía y controles), en el 4.4 los harás accesibles en Flutter y en el 4.5 los probarás con usuarios.
9. Errores frecuentes
Lo que pasa 	Por qué 	Cómo se arregla
«Los textos de la barra de abajo se cortan.» 	Hay 6 o 7 destinos en la NavigationBar: no caben. 	Deja como mucho 5 destinos principales y pasa el resto al cajón ☰ o al menú ⋮.
«No sé qué hace este icono.» 	Destinos o acciones solo con icono, sin texto ni tooltip. 	Pon label en cada NavigationDestination y tooltip en cada IconButton.
«No encuentro dónde está Ajustes.» 	Cada pantalla lo pone en un sitio distinto, o está escondido en un nivel profundo. 	Ponlo siempre en el mismo sitio: en el menú ⋮ o en el cajón, en todas las pantallas.
«Me salen dos barras abajo.» 	Se usan a la vez NavigationBar y BottomAppBar. 	Usa solo una: la de navegación para cambiar de destino; las acciones, en el AppBar o en un FAB.
«El botón atrás no me lleva a la pantalla anterior.» 	Se ha usado Navigator.pushReplacement, que sustituye la pantalla en vez de apilarla. 	Usa Navigator.push para entrar en un detalle y Navigator.pop para volver.
«He borrado la receta sin querer.» 	Borrar es un botón grande y principal, y no pide confirmación. 	Usa un TextButton lejos de la acción principal y pide confirmación con AlertDialog (u ofrece «Deshacer»).
«No sé cuál es el botón importante.» 	Hay varios FilledButton o varios FAB en la misma pantalla. 	Un solo FAB y un solo botón relleno por grupo; el resto, con borde o de texto.