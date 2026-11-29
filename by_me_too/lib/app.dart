import 'package:material_ui/material_ui.dart';

import 'screens/home_shell.dart';
import 'theme/bymetoo_theme.dart';

/// Raíz de la aplicación ByMeToo.
class ByMeTooApp extends StatelessWidget {
  /// Crea la app.
  const ByMeTooApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'By Me Too!',
      debugShowCheckedModeBanner: false,
      theme: ByMeTooTheme.light(),
      darkTheme: ByMeTooTheme.dark(),
      // La maqueta es en claro. Cambiar a ThemeMode.system para seguir el
      // modo del dispositivo.
      themeMode: ThemeMode.light,
      home: const HomeShell(),
    );
  }
}
