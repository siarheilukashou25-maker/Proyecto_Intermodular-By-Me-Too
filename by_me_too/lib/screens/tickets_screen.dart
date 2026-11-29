import 'package:material_ui/material_ui.dart';

import 'section_placeholder.dart';

/// Sección 1 · Tickets: compras cerradas y borradores.
///
/// Tiene un buscador para comprobar que el texto se conserva al cambiar de
/// pestaña (la barra va con `IndexedStack`).
class TicketsScreen extends StatelessWidget {
  /// Crea la sección.
  const TicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: TextField(
              key: Key('tickets_search'),
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Buscar tickets',
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
          ),
          TabBar(
            tabs: [
              Tab(text: 'Cerrados'),
              Tab(text: 'Borradores'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                SectionPlaceholder(
                  icon: Icons.receipt_long_outlined,
                  title: 'Sin tickets todavía',
                  message: 'Pulsa + para registrar tu primera compra.',
                ),
                SectionPlaceholder(
                  icon: Icons.edit_note,
                  title: 'Sin borradores',
                  message: 'Los tickets que dejes a medias aparecerán aquí.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
