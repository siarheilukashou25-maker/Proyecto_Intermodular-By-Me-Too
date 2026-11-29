import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/services.dart' show LogicalKeyboardKey;
import 'package:material_ui/material_ui.dart';

import '../../theme/bymetoo_bottom_bar_theme.dart';
import 'bymetoo_convex_notched_shape.dart';
import 'bymetoo_status.dart';

/// Un destino de navegación de [ByMeTooBottomBar] (solo datos visuales).
@immutable
class ByMeTooBottomBarDestination {
  /// Crea un destino.
  const ByMeTooBottomBarDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    this.semanticLabel,
    this.enabled = true,
  });

  /// Texto bajo el icono.
  final String label;

  /// Icono de contorno (estado inactivo).
  final IconData icon;

  /// Icono relleno (estado activo).
  final IconData selectedIcon;

  /// Texto para el lector de pantalla. Si es `null` se usa [label].
  final String? semanticLabel;

  /// Si es `false` el destino se ve deshabilitado y no se puede pulsar.
  final bool enabled;

  /// Los cuatro destinos de la especificación: Grupos, Tickets, Actividad y
  /// Perfil (índices 0–3).
  static const List<ByMeTooBottomBarDestination> defaults = [
    ByMeTooBottomBarDestination(
      label: 'Grupos',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
    ),
    ByMeTooBottomBarDestination(
      label: 'Tickets',
      icon: Icons.receipt_long_outlined,
      selectedIcon: Icons.receipt_long,
    ),
    ByMeTooBottomBarDestination(
      label: 'Actividad',
      icon: Icons.trending_up_outlined,
      selectedIcon: Icons.trending_up,
    ),
    ByMeTooBottomBarDestination(
      label: 'Perfil',
      icon: Icons.account_circle_outlined,
      selectedIcon: Icons.account_circle,
    ),
  ];
}

/// Barra de navegación inferior de ByMeToo.
///
/// Es una [BottomAppBar] con cuatro destinos (dos a cada lado) y un hueco
/// central con una elevación curva para el botón `+`
/// ([ByMeTooCreateButton]). Se usa dentro de un [Scaffold]:
///
/// ```dart
/// Scaffold(
///   body: IndexedStack(index: tab, children: pantallas),
///   floatingActionButton: ByMeTooCreateButton(onPressed: abrirTicket),
///   floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
///   bottomNavigationBar: ByMeTooBottomBar(
///     currentIndex: tab,
///     onDestinationSelected: (i) => setState(() => tab = i),
///   ),
/// )
/// ```
///
/// El widget **no tiene lógica de negocio**: pinta el estado que recibe y
/// avisa de los toques con [onDestinationSelected]. El índice activo puede
/// venir de [currentIndex] o, para enlazarlo con un controller, de
/// [selectedIndex] (un [ValueListenable]); si se pasan los dos, manda
/// [selectedIndex].
///
/// Pulsar el destino que ya está activo también llama a
/// [onDestinationSelected] (igual que `NavigationBar`), para que la pantalla
/// pueda, por ejemplo, volver arriba.
///
/// Colores, tamaños y radios salen de [ByMeTooBottomBarTheme].
class ByMeTooBottomBar extends StatefulWidget {
  /// Crea la barra. Todos los parámetros tienen valor por defecto.
  const ByMeTooBottomBar({
    super.key,
    this.currentIndex = 0,
    this.selectedIndex,
    this.onDestinationSelected,
    this.destinations = ByMeTooBottomBarDestination.defaults,
    this.badgeCounts = const <int>[],
    this.status = ByMeTooStatus.normal,
    this.statusMessage,
    this.semanticLabel = 'Navegación principal',
  }) : assert(currentIndex >= 0, 'currentIndex no puede ser negativo');

  /// Índice del destino activo (0 Grupos, 1 Tickets, 2 Actividad, 3 Perfil).
  final int currentIndex;

  /// Índice activo controlado desde fuera (p. ej. un `ValueNotifier<int>` del
  /// controller). Si no es `null`, tiene prioridad sobre [currentIndex].
  final ValueListenable<int>? selectedIndex;

  /// Se llama con el índice del destino pulsado. Si es `null`, todos los
  /// destinos quedan deshabilitados.
  final ValueChanged<int>? onDestinationSelected;

  /// Destinos de la barra. Debe haber un número par (mitad a cada lado del
  /// botón `+`). Por defecto, los cuatro de la especificación.
  final List<ByMeTooBottomBarDestination> destinations;

  /// Contador de la insignia de cada destino, por índice. Un valor `0` (o que
  /// falte) no muestra insignia.
  final List<int> badgeCounts;

  /// Estado visual de la barra.
  final ByMeTooStatus status;

  /// Mensaje que se anuncia al lector de pantalla en los estados
  /// [ByMeTooStatus.error] y [ByMeTooStatus.loading].
  final String? statusMessage;

  /// Etiqueta de la barra completa para el lector de pantalla.
  final String semanticLabel;

  @override
  State<ByMeTooBottomBar> createState() => _ByMeTooBottomBarState();
}

class _ByMeTooBottomBarState extends State<ByMeTooBottomBar> {
  @override
  void initState() {
    super.initState();
    widget.selectedIndex?.addListener(_onSelectedIndexChanged);
  }

  @override
  void didUpdateWidget(covariant ByMeTooBottomBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      oldWidget.selectedIndex?.removeListener(_onSelectedIndexChanged);
      widget.selectedIndex?.addListener(_onSelectedIndexChanged);
    }
  }

  @override
  void dispose() {
    widget.selectedIndex?.removeListener(_onSelectedIndexChanged);
    super.dispose();
  }

  void _onSelectedIndexChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  int get _activeIndex => widget.selectedIndex?.value ?? widget.currentIndex;

  @override
  Widget build(BuildContext context) {
    final ByMeTooBottomBarTheme theme = ByMeTooBottomBarTheme.of(context);
    final List<ByMeTooBottomBarDestination> destinations = widget.destinations;
    final int activeIndex = _activeIndex;

    assert(
      destinations.length >= 2 && destinations.length.isEven,
      'ByMeTooBottomBar necesita un número par de destinos (mínimo 2).',
    );
    assert(
      activeIndex >= 0 && activeIndex < destinations.length,
      'El índice activo ($activeIndex) está fuera de rango '
      '(0–${destinations.length - 1}).',
    );

    // null = barra deshabilitada (por estado o por no tener callback).
    final ValueChanged<int>? onSelected =
        widget.status == ByMeTooStatus.disabled
        ? null
        : widget.onDestinationSelected;
    final int half = destinations.length ~/ 2;

    Widget buildItem(int i) {
      final ByMeTooBottomBarDestination destination = destinations[i];
      return Expanded(
        child: _NavBarDestinationItem(
          destination: destination,
          isSelected: i == activeIndex,
          badgeCount: i < widget.badgeCounts.length ? widget.badgeCounts[i] : 0,
          position: i + 1,
          total: destinations.length,
          theme: theme,
          onTap: onSelected != null && destination.enabled
              ? () => onSelected(i)
              : null,
        ),
      );
    }

    final ByMeTooConvexNotchedShape shape = ByMeTooConvexNotchedShape(
      shoulderRadius: theme.shoulderRadius,
    );

    Widget bar = BottomAppBar(
      color: theme.barColor,
      surfaceTintColor: Colors.transparent,
      shadowColor: theme.shadowColor,
      elevation: theme.barElevation,
      height: theme.barHeight,
      padding: theme.barPadding,
      shape: shape,
      notchMargin: theme.notchMargin,
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: theme.maxLabelTextScale,
        child: Shortcuts(
          shortcuts: const <ShortcutActivator, Intent>{
            SingleActivator(LogicalKeyboardKey.arrowLeft): DirectionalFocusIntent(
              TraversalDirection.left,
            ),
            SingleActivator(LogicalKeyboardKey.arrowRight):
                DirectionalFocusIntent(TraversalDirection.right),
          },
          child: FocusTraversalGroup(
            child: Row(
              children: [
                for (int i = 0; i < half; i++) buildItem(i),
                SizedBox(width: theme.centerGapWidth),
                for (int i = half; i < destinations.length; i++) buildItem(i),
              ],
            ),
          ),
        ),
      ),
    );

    final bool isError = widget.status == ByMeTooStatus.error;
    final ValueListenable<ScaffoldGeometry> geometry = Scaffold.geometryOf(
      context,
    );
    bar = CustomPaint(
      painter: _BarShadowPainter(
        geometry: geometry,
        shape: shape,
        notchMargin: theme.notchMargin,
        color: theme.barShadowColor,
        blur: theme.barShadowBlur,
        offsetY: theme.barShadowOffsetY,
      ),
      foregroundPainter: _TopBorderPainter(
        geometry: geometry,
        shape: shape,
        notchMargin: theme.notchMargin,
        color: isError ? theme.errorColor : theme.borderColor,
        strokeWidth: isError ? theme.borderWidth * 2 : theme.borderWidth,
      ),
      child: bar,
    );

    if (widget.status == ByMeTooStatus.loading) {
      bar = Stack(
        clipBehavior: Clip.none,
        children: [
          bar,
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: LinearProgressIndicator(
              minHeight: theme.borderWidth * 2,
              color: theme.progressColor,
              backgroundColor: Colors.transparent,
            ),
          ),
        ],
      );
    }

    final bool announce =
        widget.status == ByMeTooStatus.error ||
        widget.status == ByMeTooStatus.loading;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: widget.semanticLabel,
      value: announce ? widget.statusMessage : null,
      liveRegion: isError,
      child: bar,
    );
  }
}

/// Un destino de la barra: área táctil ≥ 48 dp, píldora indicadora, icono e
/// etiqueta. Pinta los estados activo, inactivo, con insignia, pulsado
/// (ripple) y deshabilitado (`onTap == null`).
class _NavBarDestinationItem extends StatelessWidget {
  const _NavBarDestinationItem({
    required this.destination,
    required this.isSelected,
    required this.badgeCount,
    required this.position,
    required this.total,
    required this.theme,
    required this.onTap,
  });

  final ByMeTooBottomBarDestination destination;
  final bool isSelected;
  final int badgeCount;
  final int position;
  final int total;
  final ByMeTooBottomBarTheme theme;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bool enabled = onTap != null;
    final Color foreground = isSelected
        ? theme.selectedForegroundColor
        : theme.unselectedForegroundColor;
    final TextStyle labelStyle = isSelected
        ? theme.selectedLabelStyle
        : theme.labelStyle;

    Widget icon = Icon(
      isSelected ? destination.selectedIcon : destination.icon,
      size: theme.iconSize,
      color: foreground,
    );
    if (badgeCount > 0) {
      icon = Badge.count(
        count: badgeCount,
        maxCount: 99,
        backgroundColor: theme.badgeColor,
        textColor: theme.badgeTextColor,
        child: icon,
      );
    }

    final Widget content = AnimatedContainer(
      duration: theme.animationDuration,
      curve: Curves.easeOut,
      padding: theme.destinationPadding,
      decoration: BoxDecoration(
        color: isSelected ? theme.selectedContainerColor : Colors.transparent,
        borderRadius: theme.destinationRadius,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          icon,
          SizedBox(height: theme.iconLabelSpacing),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              destination.label,
              maxLines: 1,
              style: labelStyle.copyWith(color: foreground),
            ),
          ),
        ],
      ),
    );

    final String badgeText = badgeCount > 0
        ? ', $badgeCount ${badgeCount == 1 ? 'novedad' : 'novedades'}'
        : '';

    return Semantics(
      container: true,
      button: true,
      selected: isSelected,
      enabled: enabled,
      label: '${destination.semanticLabel ?? destination.label}$badgeText',
      hint: 'Pestaña $position de $total',
      child: Opacity(
        opacity: enabled ? 1 : theme.disabledOpacity,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: theme.minTapTarget,
              minHeight: theme.minTapTarget,
            ),
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: onTap,
                borderRadius: theme.destinationRadius,
                splashColor: theme.rippleColor,
                highlightColor: theme.rippleColor.withValues(alpha: 0.5),
                focusColor: theme.focusColor,
                hoverColor: theme.rippleColor.withValues(alpha: 0.4),
                child: ExcludeSemantics(
                  child: Center(widthFactor: 1, heightFactor: 1, child: content),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Rectángulo del botón flotante en coordenadas de la barra, ampliado con el
/// margen, igual que lo calcula `BottomAppBar` para su recorte.
Rect? _guestRect(ScaffoldGeometry g, double notchMargin) {
  final double? barTop = g.bottomNavigationBarTop;
  final Rect? fab = g.floatingActionButtonArea;
  if (barTop == null || fab == null) {
    return null;
  }
  return fab.translate(0, -barTop).inflate(notchMargin);
}

/// Sombra suave detrás de la barra que sube desde su borde superior y rodea
/// la curva central, para que la barra se distinga del contenido.
class _BarShadowPainter extends CustomPainter {
  _BarShadowPainter({
    required this.geometry,
    required this.shape,
    required this.notchMargin,
    required this.color,
    required this.blur,
    required this.offsetY,
  }) : super(repaint: geometry);

  final ValueListenable<ScaffoldGeometry> geometry;
  final ByMeTooConvexNotchedShape shape;
  final double notchMargin;
  final Color color;
  final double blur;
  final double offsetY;

  @override
  void paint(Canvas canvas, Size size) {
    if (blur <= 0) {
      return;
    }
    final Path path = shape
        .getOuterPath(
          Offset.zero & size,
          _guestRect(geometry.value, notchMargin),
        )
        .shift(Offset(0, offsetY));
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur / 2),
    );
  }

  @override
  bool shouldRepaint(covariant _BarShadowPainter oldDelegate) {
    return oldDelegate.geometry != geometry ||
        oldDelegate.shape != shape ||
        oldDelegate.notchMargin != notchMargin ||
        oldDelegate.color != color ||
        oldDelegate.blur != blur ||
        oldDelegate.offsetY != offsetY;
  }
}

/// Dibuja el borde superior de la barra siguiendo la curva central.
///
/// Usa la misma geometría del [Scaffold] que `BottomAppBar` para colocar la
/// curva justo donde está el botón flotante.
class _TopBorderPainter extends CustomPainter {
  _TopBorderPainter({
    required this.geometry,
    required this.shape,
    required this.notchMargin,
    required this.color,
    required this.strokeWidth,
  }) : super(repaint: geometry);

  final ValueListenable<ScaffoldGeometry> geometry;
  final ByMeTooConvexNotchedShape shape;
  final double notchMargin;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    if (strokeWidth <= 0) {
      return;
    }
    final Path path = shape.topEdgePath(
      Offset.zero & size,
      _guestRect(geometry.value, notchMargin),
    );
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant _TopBorderPainter oldDelegate) {
    return oldDelegate.geometry != geometry ||
        oldDelegate.shape != shape ||
        oldDelegate.notchMargin != notchMargin ||
        oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
