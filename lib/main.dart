import 'package:flutter/material.dart';

void main() {
  runApp(MiApp());
}

class MiApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Frases Motivacionales',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Color(0xFFF3EFFF),
        fontFamily: 'Arial',
      ),
      home: PantallaEstatica(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Pantalla 1: StateLessWidget
class PantallaEstatica extends StatelessWidget {
  final List<String> frases = [
    '¡Hoy es un gran día para aprender!',
    'Sigue adelante, no te rindas.',
    'Cree en ti y todo será posible.',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.lightbulb_outline, color: Colors.yellowAccent),
            SizedBox(width: 10),
            Text('Frases Motivacionales'),
          ],
        ),
        backgroundColor: Colors.deepPurple,
        elevation: 8,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Frases motivacionales (StateLessWidget):',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Colors.deepPurple,
              ),
            ),
            SizedBox(height: 16),
            ...frases.map(
              (frase) => Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                margin: EdgeInsets.symmetric(vertical: 8),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(frase, style: TextStyle(fontSize: 18)),
                ),
              ),
            ),
            Spacer(),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PantallaDinamica()),
                  );
                },
                icon: Icon(Icons.play_arrow),
                label: Text('Ver frases dinámicas'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  textStyle: TextStyle(fontSize: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// Pantalla 2: StateFulWidget
class PantallaDinamica extends StatefulWidget {
  @override
  _PantallaDinamicaState createState() => _PantallaDinamicaState();
}

class _PantallaDinamicaState extends State<PantallaDinamica> {
  final List<String> frases = [
    '¡Hoy es un gran día para aprender!',
    'Sigue adelante, no te rindas.',
    'Cree en ti y todo será posible.',
    'El éxito está en la constancia.',
    'Nunca es tarde para empezar.',
    'Cada día es una nueva oportunidad.',
    'Confía en el proceso.',
    'Pequeños pasos logran grandes cambios.',
  ];

  int indice = 0;

  void mostrarSiguienteFrase() {
    setState(() {
      indice = (indice + 1) % frases.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.autorenew, color: Colors.yellowAccent),
            SizedBox(width: 10),
            Text('Frase Dinámica'),
          ],
        ),
        backgroundColor: Colors.deepPurple,
        elevation: 8,
      ),
      body: Center(
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          elevation: 10,
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 24),
            child: Text(
              frases[indice],
              style: TextStyle(fontSize: 24, color: Colors.deepPurple),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: mostrarSiguienteFrase,
        backgroundColor: Colors.deepPurple,
        child: Icon(Icons.refresh, color: Colors.yellowAccent),
        tooltip: 'Mostrar otra frase',
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back),
              label: Text('Volver'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                textStyle: TextStyle(fontSize: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
