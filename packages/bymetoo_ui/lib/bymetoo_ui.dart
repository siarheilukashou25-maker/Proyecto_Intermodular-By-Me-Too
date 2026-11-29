/// Componentes visuales reutilizables de la aplicación ByMeToo.
///
/// * [ByMeTooBottomBar]: barra de navegación inferior con cuatro destinos
///   (Grupos, Tickets, Actividad y Perfil) y hueco central para el botón `+`.
/// * [ByMeTooCreateButton]: botón central `+` para crear una compra.
/// * [ByMeTooBottomBarTheme]: colores, tamaños y radios (`ThemeExtension`),
///   con variantes [ByMeTooBottomBarTheme.light] y [ByMeTooBottomBarTheme.dark].
/// * [ByMeTooStatus]: estado visual (normal, deshabilitado, error, cargando).
///
/// ```dart
/// Scaffold(
///   floatingActionButton: ByMeTooCreateButton(onPressed: abrirTicket),
///   floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
///   bottomNavigationBar: ByMeTooBottomBar(
///     currentIndex: pestana,
///     onDestinationSelected: (i) => setState(() => pestana = i),
///   ),
/// )
/// ```
library;

export 'src/bottom_bar/bymetoo_bottom_bar.dart';
export 'src/bottom_bar/bymetoo_convex_notched_shape.dart';
export 'src/bottom_bar/bymetoo_create_button.dart';
export 'src/bottom_bar/bymetoo_status.dart';
export 'src/theme/bymetoo_bottom_bar_theme.dart';
export 'src/theme/bymetoo_colors.dart';
