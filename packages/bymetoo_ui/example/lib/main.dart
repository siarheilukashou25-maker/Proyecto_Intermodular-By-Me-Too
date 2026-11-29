import 'package:material_ui/material_ui.dart';
import 'package:bymetoo_ui/bymetoo_ui.dart';

/// App de ejemplo del paquete `bymetoo_ui`.
void main() => runApp(const EjemploApp());

/// Muestra la barra inferior y el botón `+` del paquete.
class EjemploApp extends StatelessWidget {
  /// Crea la app de ejemplo.
  const EjemploApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'bymetoo_ui · ejemplo',
      theme: ThemeData(extensions: [ByMeTooBottomBarTheme.light()]),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        extensions: [ByMeTooBottomBarTheme.dark()],
      ),
      home: const PantallaEjemplo(),
    );
  }
}

/// Pantalla con la barra: al pulsar una pestaña cambia el texto central y
/// el botón `+` muestra un aviso.
class PantallaEjemplo extends StatefulWidget {
  /// Crea la pantalla de ejemplo.
  const PantallaEjemplo({super.key});

  @override
  State<PantallaEjemplo> createState() => _PantallaEjemploState();
}

class _PantallaEjemploState extends State<PantallaEjemplo> {
  int _pestana = 0;

  @override
  Widget build(BuildContext context) {
    final String nombre =
        ByMeTooBottomBarDestination.defaults[_pestana].label;
    return Scaffold(
      body: Center(child: Text('Pestaña: $nombre')),
      floatingActionButton: ByMeTooCreateButton(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Crear nueva compra')),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: ByMeTooBottomBar(
        currentIndex: _pestana,
        onDestinationSelected: (i) => setState(() => _pestana = i),
        badgeCounts: const [0, 2, 0, 0],
      ),
    );
  }
}
