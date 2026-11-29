import 'package:material_ui/material_ui.dart';

import 'repositories/interfaces/grupo_repository.dart';
import 'screens/home_shell.dart';
import 'theme/bymetoo_theme.dart';

/// Raíz de la aplicación ByMeToo.
class ByMeTooApp extends StatelessWidget {
  /// Crea la app.
  const ByMeTooApp({super.key, this.gruposRepositorio, this.uid});

  /// Repositorio de grupos (`null` = Firebase). Los tests pasan uno falso.
  final GrupoRepository? gruposRepositorio;

  /// Usuario actual (`null` = el de Firebase Auth). Los tests pasan uno fijo.
  final String? uid;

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
      home: HomeShell(gruposRepositorio: gruposRepositorio, uid: uid),
    );
  }
}
