import 'package:material_ui/material_ui.dart';

import 'section_placeholder.dart';

/// Sección 0 · Grupos: pisos o eventos compartidos y sus saldos.
class GruposScreen extends StatelessWidget {
  /// Crea la sección.
  const GruposScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SectionPlaceholder(
      icon: Icons.home_outlined,
      title: 'Todavía no tienes grupos',
      message: 'Aquí verás tus pisos compartidos y eventos con sus saldos.',
    );
  }
}
