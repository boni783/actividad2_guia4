import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MyHomePage());
  }
}

class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String textFromFile = 'Vacío';

  Future<void> loadFile() async {
    try {
      String text = await rootBundle.loadString(
        'archivos_texto/mis_apuntes.txt',
      );
      setState(() {
        textFromFile = text;
      });
    } catch (e) {
      setState(() {
        textFromFile = 'Error al cargar el archivo';
      });
    }
  }

  void clearText() {
    setState(() {
      textFromFile = 'Vacío';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Leer archivo de texto')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              textFromFile,
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: loadFile,
              child: const Text('Cargar archivo'),
            ),
            ElevatedButton(onPressed: clearText, child: const Text('Limpiar')),
          ],
        ),
      ),
    );
  }
}
