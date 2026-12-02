import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

void main() => runApp(const MaterialApp(home: Semaforo()));

Color? colorPara(String frase) {
  final texto = frase.toLowerCase();
  if (texto.contains('rojo')) return Colors.red;
  if (texto.contains('amarillo')) return Colors.amber;
  if (texto.contains('verde')) return Colors.green;
  return null;
}

class Semaforo extends StatefulWidget {
  const Semaforo({super.key});

  @override
  State<Semaforo> createState() => _SemaforoState();
}

class _SemaforoState extends State<Semaforo> {
  final SpeechToText _voz = SpeechToText();
  bool _disponible = false;
  String _oido = '';
  Color _color = Colors.grey;

  @override
  void initState() {
    super.initState();
    _iniciar();
  }

  Future<void> _iniciar() async {
    final ok = await _voz.initialize(
      onStatus: (estado) => setState(() {}),
    );
    setState(() => _disponible = ok);
  }

  Future<void> _escuchar() async {
    await _voz.listen(
      onResult: _alResultado,
      listenOptions: SpeechListenOptions(
        localeId: 'es_ES',
        listenFor: const Duration(seconds: 10),
        pauseFor: const Duration(seconds: 3),
        partialResults: true,
      ),
    );
  }

  Future<void> _parar() async {
    await _voz.stop();
  }

  void _alResultado(SpeechRecognitionResult resultado) {
    setState(() {
      _oido = resultado.recognizedWords;
      if (resultado.finalResult) {
        _color = colorPara(_oido) ?? _color;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final escuchando = _voz.isListening;
    return Scaffold(
      appBar: AppBar(title: const Text('Semáforo por voz')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 24,
          children: [
            CircleAvatar(radius: 80, backgroundColor: _color),
            Text(_disponible
                ? 'Pulsa el micrófono y di «rojo», «amarillo» o «verde»'
                : 'El reconocimiento de voz no está disponible'),
            Text(_oido, style: const TextStyle(fontSize: 22)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: !_disponible ? null : (escuchando ? _parar : _escuchar),
        child: Icon(escuchando ? Icons.mic : Icons.mic_none),
      ),
    );
  }
}
