import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dayana Guillen',
      theme: ThemeData(
        // Cambiar el esquema de color a tonalidades azules y moradas
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 92, 78, 214)),
        appBarTheme: AppBarTheme(
          backgroundColor: const Color.fromARGB(255, 102, 100, 211), // Color azul en el AppBar
          titleTextStyle: TextStyle(
            fontSize: 24.0, // Título más grande
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      home: const MyHomePage(title: 'Rauw Alejandro'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  // Lista de canciones de Rauw Alejandro
  final List<Map<String, String>> rauwSongs = [
    {'label': '🎶 Todo de Ti', 'file': 'todo_de_ti.mp3'},
    {'label': '▶️ Cúrame', 'file': 'curame.mp3'},
    {'label': '🎶 Reloj', 'file': 'reloj.mp3'},
    {'label': '▶️ La Nota', 'file': 'la_nota.mp3'},
  ];

  // Reproducir sonido
  void _playSound(String fileName) async {
    await _audioPlayer.stop();
    await _audioPlayer.play(AssetSource('audio/$fileName'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 113, 179, 255), // Color del AppBar
        title: Text(
          'Rauw Alejandro',
          style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '¡Escucha los éxitos de Rauw Alejandro!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            ...rauwSongs.map((song) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(250, 60),
                      textStyle: const TextStyle(fontSize: 20),
                      backgroundColor: const Color.fromARGB(255, 135, 201, 255), // Fondo azul para los botones
                    ),
                    icon: const Icon(Icons.music_note, size: 32),
                    label: Text(song['label']!),
                    onPressed: () => _playSound(song['file']!),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
