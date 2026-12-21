
♿ 4.1 Usabilidad y accesibilidad: principios y estándares (RA4 · CE a, b)
Requisitos de finalización
♿ 4.1 Usabilidad y accesibilidad: principios y estándares

En las unidades anteriores has construido aplicaciones Flutter que funcionan. En esta unidad vamos a conseguir que, además, sean fáciles de usar y que las pueda usar todo el mundo. Ese es el trabajo de toda la UT4: cada uno de vosotros va a mejorar una aplicación propia que hizo en la UT1, la UT2 o la UT3.

Corresponde al RA4 (genera interfaces gráficas de usuario siguiendo criterios de usabilidad y accesibilidad), criterios a) y b).

🎯 Qué vas a aprender

CE a) Identificar los principales estándares de usabilidad y accesibilidad: qué dicen y quién los publica.

CE b) Valorar por qué conviene seguir esos estándares al diseñar una aplicación.

Al final de la sesión tendrás una lista de problemas de tu propia app, que será el punto de partida del 4.2.
1. ¿Qué es la usabilidad?

La norma ISO 9241-11 (la ISO es la Organización Internacional de Normalización) define la usabilidad como el grado en que un producto puede ser usado por unos usuarios concretos para conseguir unos objetivos concretos con eficacia, eficiencia y satisfacción, en un contexto de uso determinado.
Palabra 	Qué significa 	Ejemplo en una app de la compra
Eficacia 	El usuario consigue lo que quería, completo y sin errores. 	Consigue añadir «leche» a la lista.
Eficiencia 	Lo consigue con poco esfuerzo: pocos pasos, poco tiempo. 	Lo hace con dos toques, no con siete.
Satisfacción 	Se siente cómodo y no se frustra. 	No le dan ganas de desinstalar la app.
Contexto de uso 	Quién la usa, para qué, con qué dispositivo y en qué entorno. 	En el súper, con una mano, con prisa y con poca cobertura.

Jakob Nielsen, uno de los expertos en usabilidad más conocidos, la explica con cinco atributos:

    Facilidad de aprendizaje: la primera vez que la usas, sabes hacer lo básico.
    Eficiencia: cuando ya la conoces, haces las tareas rápido.
    Memorabilidad: si vuelves después de un tiempo, no tienes que aprenderla otra vez.
    Errores: cometes pocos errores, no son graves y es fácil salir de ellos.
    Satisfacción: es agradable de usar.

Las 10 heurísticas de Nielsen

Una heurística es una regla práctica, un «consejo de experto» que sirve para revisar una interfaz sin necesidad de hacer pruebas con usuarios. Las de Nielsen son las más usadas:
# 	Heurística 	Qué pide 	Ejemplo en una app móvil
1 	Visibilidad del estado del sistema 	La app siempre dice qué está pasando. 	Un indicador de carga mientras se descargan los datos; un SnackBar «Producto guardado».
2 	Relación entre el sistema y el mundo real 	Hablar el idioma del usuario, no el del programador. 	Poner «No hay conexión a internet» en vez de «SocketException».
3 	Control y libertad del usuario 	Poder deshacer y salir fácilmente. 	Tras borrar un correo, un botón «Deshacer»; el botón atrás funciona.
4 	Consistencia y estándares 	Lo mismo se hace siempre igual, y como en otras apps. 	El menú siempre en el mismo sitio; la lupa siempre significa buscar.
5 	Prevención de errores 	Mejor evitar el error que explicarlo después. 	Desactivar «Enviar» hasta que el formulario esté completo; pedir confirmación antes de borrar todo.
6 	Reconocer mejor que recordar 	Mostrar las opciones en vez de obligar a memorizarlas. 	Sugerir búsquedas recientes; un desplegable con las provincias.
7 	Flexibilidad y eficiencia de uso 	Atajos para quien ya sabe usar la app. 	Deslizar para borrar; favoritos; rellenar con datos guardados.
8 	Diseño estético y minimalista 	Solo lo necesario; lo demás estorba. 	Una pantalla de inicio con 4 opciones claras, no con 20 botones.
9 	Ayudar a reconocer, diagnosticar y recuperarse de errores 	Mensajes de error claros y con solución. 	«La contraseña debe tener al menos 8 caracteres» junto al campo, en vez de «Error 400».
10 	Ayuda y documentación 	Ayuda breve, fácil de encontrar y centrada en la tarea. 	Un recorrido de bienvenida de 3 pantallas; un icono ⓘ junto a un campo difícil.
2. ¿Qué es la accesibilidad?

Una aplicación es accesible cuando la pueden usar todas las personas, también las que tienen alguna discapacidad, sin depender de la ayuda de otra persona. La usabilidad pregunta «¿es fácil de usar?»; la accesibilidad pregunta «¿puede usarla todo el mundo?».
Quién 	Qué necesita 	Ayudas que usa
Discapacidad visual (ceguera, baja visión, daltonismo) 	Textos que se puedan agrandar, buen contraste, no depender solo del color, que todo tenga nombre. 	Lector de pantalla (TalkBack en Android, VoiceOver en iOS), ampliador, tamaño de letra grande.
Discapacidad auditiva 	Subtítulos, avisos visuales además de los sonidos. 	Subtítulos, vibración.
Discapacidad motriz 	Botones grandes y separados, no exigir gestos difíciles ni rapidez. 	Accesibilidad con interruptores, control por voz, teclado.
Discapacidad cognitiva 	Textos claros y cortos, pasos sencillos, tiempo suficiente. 	Lectura fácil, pictogramas.

💡 Todos necesitamos accesibilidad alguna vez

Muchas limitaciones son temporales o vienen de la situación: un brazo escayolado (usas el móvil con una sola mano), el sol dando en la pantalla (necesitas buen contraste), el ruido del autobús (no oyes los avisos), ir cargado con bolsas, o la vista cansada al hacerte mayor.

Por eso lo que se diseña para personas con discapacidad acaba ayudando a todos.

Esta idea tiene nombre: diseño universal (o diseño para todos). Consiste en diseñar desde el principio para el mayor número posible de personas, en vez de hacer una versión «normal» y otra «adaptada». Un ejemplo fuera de la informática son las rampas: las necesita quien va en silla de ruedas, pero también las usa quien lleva un carrito de bebé o una maleta.
3. Estándares y normas
WCAG 2.2: las pautas del W3C

El W3C (World Wide Web Consortium) es el organismo internacional que crea los estándares de la web, como HTML o CSS. Dentro del W3C, la WAI (Web Accessibility Initiative, Iniciativa de Accesibilidad Web) se dedica a la accesibilidad. La WAI publica las WCAG (Web Content Accessibility Guidelines, Pautas de Accesibilidad para el Contenido Web). La versión actual es la WCAG 2.2, de octubre de 2023.

Aunque nacieron para la web, se aplican también a las aplicaciones móviles: las leyes europeas y españolas las usan como referencia para las apps. Se organizan en 4 principios, que se recuerdan con la sigla POUR (en inglés: Perceivable, Operable, Understandable, Robust):
Principio 	Qué pide 	Ejemplos en una app móvil
Perceptible 	Toda la información se puede percibir con algún sentido. 	Contraste de al menos 4,5:1 entre texto normal y fondo (3:1 en texto grande). Imágenes e iconos con una descripción. No depender solo del color: un campo con error se marca en rojo y con un mensaje. El texto se puede agrandar hasta el 200 % sin que se corte.
Operable 	Todos los controles se pueden usar. 	Objetivos táctiles grandes: WCAG 2.2 pide como mínimo 24 × 24 píxeles en el nivel AA y 44 × 44 en el AAA (las guías de Android y Apple piden más, ver el punto 4). Que se pueda manejar con teclado o con interruptores. Dar tiempo suficiente.
Comprensible 	La información y el manejo se entienden. 	Etiquetas en los campos de un formulario («Correo electrónico», no un campo vacío). Mensajes de error que explican cómo arreglarlo. Navegación que se comporta siempre igual.
Robusto 	Funciona con las tecnologías de apoyo, hoy y mañana. 	Compatible con los lectores de pantalla: cada control tiene nombre, función y estado («Borrar producto, botón»). Usar widgets estándar en vez de dibujar botones «a mano».

Cada pauta tiene criterios de conformidad con un nivel:

    Nivel A: lo mínimo imprescindible. Si no se cumple, algunas personas no podrán usar la app.
    Nivel AA: el nivel recomendado y el que exigen las leyes. Incluye el A.
    Nivel AAA: el nivel más alto. No se exige para todo un sitio o app, porque algunos contenidos no pueden cumplirlo.

Normas europeas y españolas
Norma 	Qué es 	A quién obliga
EN 301 549 	Norma europea de requisitos de accesibilidad para productos y servicios TIC (tecnologías de la información y la comunicación): web, apps, software, hardware… Para la web y las apps recoge los criterios A y AA de WCAG. En España se publica como UNE-EN 301 549. 	Es la referencia técnica que usan las leyes de abajo para decir qué es «accesible».
Real Decreto 1112/2018, de 7 de septiembre 	Norma española sobre la accesibilidad de los sitios web y aplicaciones para dispositivos móviles del sector público. Exige cumplir la EN 301 549, es decir, el nivel AA de WCAG. Obliga además a publicar una declaración de accesibilidad y a ofrecer un medio para comunicar problemas. 	Administraciones públicas: ayuntamientos, consejerías, la Seguridad Social, universidades públicas…
Directiva (UE) 2019/882, la Ley Europea de Accesibilidad (EAA, European Accessibility Act) 	Exige accesibilidad en productos y servicios de uso diario: móviles y ordenadores, cajeros, comercio electrónico, banca, billetes de transporte, libros electrónicos… En España se incorporó con la Ley 11/2023, de 8 de mayo, y se aplica desde el 28 de junio de 2025. 	Empresas privadas que ofrecen esos productos y servicios. Las microempresas que prestan servicios (menos de 10 personas) están exentas.
ISO 9241 	Familia de normas internacionales de ergonomía de la interacción persona-sistema. Algunas partes: la 11 (usabilidad, la definición del punto 1), la 110 (principios de diálogo con el usuario), la 171 (accesibilidad del software) y la 210 (diseño centrado en las personas). 	No es una ley: es una norma voluntaria que siguen empresas y administraciones.

⚖️ Qué significa para ti como programador

Si algún día desarrollas una app para un ayuntamiento, para un banco o para una tienda en línea, la accesibilidad no será opcional: será un requisito del contrato y de la ley.
4. Las guías de diseño de cada plataforma

Además de las normas, Google y Apple publican sus propias guías de diseño. Explican cómo deben ser los componentes de sus sistemas para que todas las apps se parezcan y los usuarios sepan usarlas sin aprender de nuevo.
Guía 	De quién 	En Flutter 	Objetivo táctil mínimo
Material Design 3 	Google (Android) 	Los widgets de MaterialApp. Desde Flutter 3.16, useMaterial3 está activado por defecto. 	48 × 48 dp
Human Interface Guidelines (HIG) 	Apple (iOS, iPadOS, macOS…) 	Los widgets Cupertino: CupertinoApp, CupertinoButton… 	44 × 44 pt

Las dos guías te dicen cómo usar los componentes (botones, barras, diálogos), qué tamaño deben tener, cómo usar el color (paletas con suficiente contraste, también en modo oscuro), qué tipografía usar y en qué tamaños, y cómo mantener la consistencia entre pantallas.

📏 ¿Qué es un dp?

Un dp (density-independent pixel, píxel independiente de la densidad) es una medida que ocupa lo mismo en cualquier pantalla, tenga más o menos píxeles. En Android, 1 dp es aproximadamente 1/160 de pulgada: en un móvil de alta densidad, 1 dp pueden ser 3 píxeles físicos. Apple usa el punto (pt) con la misma idea.

En Flutter, los tamaños que escribes (width: 48, fontSize: 16) son píxeles lógicos, que equivalen a los dp. Por eso 48 en Flutter mide casi lo mismo en cualquier móvil: unos 7-9 mm, el tamaño de la yema de un dedo.
5. ¿Por qué usar estándares?
Razón 	Explicación
El usuario ya sabe usar tu app 	Si los botones, iconos y gestos funcionan como en el resto de apps, no tiene que aprender nada nuevo (heurística 4).
Menos errores 	Las guías recogen años de pruebas con usuarios: lo que funciona y lo que confunde.
Llega a más gente 	Según la OMS (Organización Mundial de la Salud), unos 1300 millones de personas, 1 de cada 6, viven con una discapacidad importante. A eso súmale las personas mayores y las limitaciones temporales.
Es obligatorio 	En el sector público (RD 1112/2018) y en muchos servicios privados (Ley 11/2023) desde junio de 2025.
Mejor en las tiendas 	Una app fácil de usar recibe mejores valoraciones y menos desinstalaciones, y eso la ayuda a aparecer mejor colocada en Google Play y en la App Store.
Menos coste de soporte 	Menos llamadas y correos de «no sé cómo se hace» y menos cambios después de publicar.
Trabajo en equipo 	Diseñadores y programadores hablan el mismo idioma («nivel AA», «48 dp») y las decisiones no dependen del gusto de cada uno.
6. Un ejemplo en Flutter: antes y después

Imagina una lista de la compra con un botón para borrar cada producto. Esta es una versión que funciona, pero que tiene varios problemas:

// ❌ ANTES: icono pequeño, sin descripción y gris claro
class BotonBorrarAntes extends StatelessWidget {
  const BotonBorrarAntes({super.key, required this.alPulsar});

  final VoidCallback alPulsar;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: alPulsar,
      child: const Icon(Icons.delete, size: 16, color: Colors.black26),
    );
  }
}

    Icono de 16 píxeles: el área táctil es mucho menor que 48 × 48 dp. Es fácil fallar o pulsar el de al lado (Operable).
    Gris muy claro (Colors.black26) sobre blanco: no llega al contraste necesario (Perceptible).
    Sin descripción: un lector de pantalla no sabe qué es. La persona ciega solo oye que hay algo, sin saber qué hace (Robusto).
    GestureDetector no es un botón: el sistema no lo anuncia como botón ni se le puede dar el foco con el teclado.

La versión mejorada usa un widget estándar de Material, IconButton:

// ✅ DESPUÉS: IconButton con tooltip y tamaño táctil de 48 x 48
class BotonBorrarDespues extends StatelessWidget {
  const BotonBorrarDespues({super.key, required this.alPulsar});

  final VoidCallback alPulsar;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: alPulsar,
      tooltip: 'Borrar producto',
      icon: const Icon(Icons.delete_outline),
      color: Colors.red.shade700,
    );
  }
}

Cambio 	Qué consigue
IconButton 	Es un botón de verdad: Material le da un área táctil de 48 × 48 aunque el icono sea más pequeño, efecto al pulsar y foco con el teclado.
tooltip: 'Borrar producto' 	Al mantenerlo pulsado aparece el texto, y TalkBack y VoiceOver lo leen en voz alta. Una sola línea arregla el problema del lector de pantalla.
Icons.delete_outline y Colors.red.shade700 	Icono reconocible y color oscuro con contraste suficiente sobre el fondo blanco.

Si quieres probarlo, este es el programa completo. Sustituye lib/main.dart y ejecútalo en el emulador o en Chrome con flutter run -d chrome. Cambia BotonBorrarDespues por BotonBorrarAntes en trailing para comparar los dos botones.

import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ListaCompra()));

class ListaCompra extends StatefulWidget {
  const ListaCompra({super.key});

  @override
  State<ListaCompra> createState() => _ListaCompraState();
}

class _ListaCompraState extends State<ListaCompra> {
  final List<String> _productos = ['Leche', 'Pan', 'Plátanos'];

  void _borrar(int i) {
    setState(() => _productos.removeAt(i));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lista de la compra')),
      body: ListView.builder(
        itemCount: _productos.length,
        itemBuilder: (context, i) => ListTile(
          title: Text(_productos[i]),
          trailing: BotonBorrarDespues(alPulsar: () => _borrar(i)),
        ),
      ),
    );
  }
}

// ❌ ANTES: icono pequeño, sin descripción y gris claro
class BotonBorrarAntes extends StatelessWidget {
  const BotonBorrarAntes({super.key, required this.alPulsar});

  final VoidCallback alPulsar;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: alPulsar,
      child: const Icon(Icons.delete, size: 16, color: Colors.black26),
    );
  }
}

// ✅ DESPUÉS: IconButton con tooltip y tamaño táctil de 48 x 48
class BotonBorrarDespues extends StatelessWidget {
  const BotonBorrarDespues({super.key, required this.alPulsar});

  final VoidCallback alPulsar;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: alPulsar,
      tooltip: 'Borrar producto',
      icon: const Icon(Icons.delete_outline),
      color: Colors.red.shade700,
    );
  }
}

🔭 Lo veremos en el 4.4

Flutter tiene más herramientas de accesibilidad: el widget Semantics para describir cualquier parte de la pantalla, el tamaño de letra del sistema (textScaler) y pruebas automáticas que comprueban los tamaños y las etiquetas. De momento quédate con la idea: usa los widgets estándar y dales un nombre.
7. Actividad en clase: revisa tu propia app

Abre una aplicación que hayas hecho tú en la UT1, la UT2 o la UT3 (la tarjeta de presentación, la tienda, el semáforo por voz… la que quieras mejorar durante la unidad). Ejecútala en el emulador de Android o en Chrome con flutter run -d chrome. No hace falta un móvil.

Busca 3 problemas de usabilidad y 3 problemas de accesibilidad. Para encontrarlos, prueba esto:

    Haz las tareas principales como si fuera la primera vez. ¿Sabes siempre qué está pasando? ¿Puedes deshacer?
    Introduce datos incorrectos o deja campos vacíos. ¿Qué mensaje sale?
    Sube el tamaño de letra (en el emulador: Ajustes → Pantalla → Tamaño de fuente; en Chrome: Ctrl +). ¿Se corta algún texto?
    Mira los colores. Comprueba el contraste de algún texto con el Comprobador de contraste de WebAIM.
    Mide los botones: ¿alguno es más pequeño de 48 × 48? ¿Hay iconos sin texto ni tooltip?
    ¿Hay información que solo se da con el color?

Anótalos en una tabla como esta, en tu cuaderno o en un documento:
# 	Pantalla 	Problema 	Tipo 	Heurística de Nielsen o principio POUR que incumple
1 	Inicio 	Al pulsar «Guardar» no aparece ningún aviso. 	Usabilidad 	H1 · Visibilidad del estado del sistema
2 	Inicio 	El icono de la papelera no tiene tooltip. 	Accesibilidad 	Robusto (y Perceptible)
3 	… 	… 	… 	…

✅ Guarda tu lista

Esta lista de 6 problemas es el punto de partida del apartado 4.2: allí aprenderás a evaluar la app con más detalle y a decidir qué arreglar primero. Más adelante, durante la unidad, irás corrigiéndolos.

Para recordar

Usabilidad (ISO 9241-11): eficacia, eficiencia y satisfacción en un contexto de uso. Las 10 heurísticas de Nielsen sirven para revisarla.

Accesibilidad: que la app la pueda usar todo el mundo. El diseño universal ayuda a todos, también en situaciones temporales.

WCAG 2.2 (W3C/WAI): principios POUR y niveles A, AA y AAA. Las leyes exigen el AA.

EN 301 549 es la norma técnica europea; el RD 1112/2018 obliga al sector público y la Ley 11/2023 (que aplica en España la Ley Europea de Accesibilidad) a muchos servicios privados desde junio de 2025.

Material Design 3 (48 × 48 dp) y las HIG de Apple (44 × 44 pt) concretan cómo hacerlo en cada plataforma.

En Flutter: widgets estándar + un nombre para cada control (tooltip) + tamaños táctiles suficientes.
