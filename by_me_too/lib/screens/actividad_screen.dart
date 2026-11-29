import 'package:material_ui/material_ui.dart';

import 'section_placeholder.dart';

/// Sección 2 · Actividad: muro cronológico de movimientos.
class ActividadScreen extends StatelessWidget {
  /// Crea la sección.
  const ActividadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SectionPlaceholder(
      icon: Icons.trending_up,
      title: 'Sin actividad reciente',
      message:
          'Aquí aparecerán las compras, productos añadidos y deudas pagadas '
          'de tus grupos.',
    );
  }
}
