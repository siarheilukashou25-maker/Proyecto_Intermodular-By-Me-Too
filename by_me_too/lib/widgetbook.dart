// Catálogo Widgetbook de los widgets de ByMeToo (riesgo R-01).
//
// Ejecutar desde by_me_too/:
//   flutter run -t lib/widgetbook.dart -d chrome
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import 'theme/bymetoo_theme.dart';
import 'widgets/widgets.dart';

void main() => runApp(const ByMeTooWidgetbook());

/// Catálogo de componentes con temas claro y oscuro.
class ByMeTooWidgetbook extends StatelessWidget {
  /// Crea el catálogo.
  const ByMeTooWidgetbook({super.key});

  @override
  Widget build(BuildContext context) {
    // Widgetbook.material/MaterialThemeAddon usan el ThemeData de
    // package:flutter/material.dart, que no es el mismo tipo que el de
    // material_ui. Por eso se monta la app con el MaterialApp de material_ui
    // y se usa el ThemeAddon genérico.
    return Widgetbook(
      appBuilder: (context, child) =>
          MaterialApp(debugShowCheckedModeBanner: false, home: child),
      addons: [
        ThemeAddon<ThemeData>(
          themes: [
            WidgetbookTheme(name: 'Claro', data: ByMeTooTheme.light()),
            WidgetbookTheme(name: 'Oscuro', data: ByMeTooTheme.dark()),
          ],
          themeBuilder: (context, theme, child) =>
              Theme(data: theme, child: child),
        ),
      ],
      directories: [
        WidgetbookFolder(
          name: 'Navegación',
          children: [
            WidgetbookComponent(
              name: 'ByMeTooBottomBar',
              useCases: [
                for (final ByMeTooStatus status in ByMeTooStatus.values)
                  WidgetbookUseCase(
                    name: _statusName(status),
                    builder: (context) => _BarPreview(status: status),
                  ),
              ],
            ),
            WidgetbookComponent(
              name: 'ByMeTooCreateButton',
              useCases: [
                for (final ByMeTooStatus status in ByMeTooStatus.values)
                  WidgetbookUseCase(
                    name: _statusName(status),
                    builder: (context) => Scaffold(
                      body: Center(
                        child: ByMeTooCreateButton(
                          status: status,
                          statusMessage: _statusMessage(status),
                          onPressed: () {},
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

String _statusName(ByMeTooStatus status) => switch (status) {
  ByMeTooStatus.normal => 'Normal',
  ByMeTooStatus.disabled => 'Deshabilitado',
  ByMeTooStatus.error => 'Error',
  ByMeTooStatus.loading => 'Cargando',
};

String? _statusMessage(ByMeTooStatus status) => switch (status) {
  ByMeTooStatus.error => 'Sin conexión',
  ByMeTooStatus.loading => 'Sincronizando…',
  _ => null,
};

/// Barra + botón dentro de un Scaffold, con knobs para el índice y las
/// insignias.
class _BarPreview extends StatelessWidget {
  const _BarPreview({required this.status});

  final ByMeTooStatus status;

  @override
  Widget build(BuildContext context) {
    final int index = context.knobs.int.slider(
      label: 'currentIndex',
      initialValue: 0,
      min: 0,
      max: 3,
      divisions: 3,
    );
    final int ticketsBadge = context.knobs.int.slider(
      label: 'Insignia Tickets',
      initialValue: 2,
      min: 0,
      max: 120,
    );
    final int actividadBadge = context.knobs.int.slider(
      label: 'Insignia Actividad',
      initialValue: 0,
      min: 0,
      max: 120,
    );
    final bool withButton = context.knobs.boolean(
      label: 'Mostrar botón +',
      initialValue: true,
    );
    return Scaffold(
      body: const SizedBox.expand(),
      floatingActionButton: withButton
          ? ByMeTooCreateButton(
              status: status,
              statusMessage: _statusMessage(status),
              onPressed: () {},
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: ByMeTooBottomBar(
        currentIndex: index,
        status: status,
        statusMessage: _statusMessage(status),
        badgeCounts: [0, ticketsBadge, actividadBadge, 0],
        onDestinationSelected: (_) {},
      ),
    );
  }
}
