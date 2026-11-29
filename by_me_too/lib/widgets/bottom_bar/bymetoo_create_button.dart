import 'package:material_ui/material_ui.dart';

import '../../theme/bymetoo_bottom_bar_theme.dart';
import 'bymetoo_status.dart';

/// Botón central `+` para crear una compra (ticket).
///
/// Es un [FloatingActionButton] circular pensado para ir en
/// `Scaffold.floatingActionButton` con
/// `FloatingActionButtonLocation.centerDocked`, de modo que sobresale la mitad
/// por encima de [ByMeTooBottomBar] y queda dentro de su curva central.
///
/// Estados:
/// * **Habilitado**: fondo menta, icono `+` en negro carbón y sombra suave.
/// * **Pulsado**: ripple `#E2E8E5` y más elevación.
/// * **Deshabilitado** (`onPressed == null` o [ByMeTooStatus.disabled]): tono
///   neutro apagado, contraste reducido y sin elevación.
/// * **Cargando** ([ByMeTooStatus.loading]): indicador circular y no se puede
///   pulsar (evita abrir dos tickets con un doble toque).
/// * **Error** ([ByMeTooStatus.error]): color de error; se puede pulsar para
///   reintentar.
///
/// El widget no abre nada por sí mismo: avisa con [onPressed] y la pantalla
/// decide (p. ej. abrir la hoja modal del ticket).
class ByMeTooCreateButton extends StatelessWidget {
  /// Crea el botón. Todos los parámetros tienen valor por defecto.
  const ByMeTooCreateButton({
    super.key,
    this.onPressed,
    this.status = ByMeTooStatus.normal,
    this.icon = Icons.add,
    this.tooltip = 'Crear nueva compra',
    this.statusMessage,
  });

  /// Se llama al pulsar. Si es `null`, el botón queda deshabilitado.
  final VoidCallback? onPressed;

  /// Estado visual del botón.
  final ByMeTooStatus status;

  /// Icono central.
  final IconData icon;

  /// Texto del tooltip y etiqueta para el lector de pantalla.
  final String tooltip;

  /// Mensaje para el lector de pantalla en los estados de error y carga.
  /// En error también sustituye al [tooltip].
  final String? statusMessage;

  @override
  Widget build(BuildContext context) {
    final ByMeTooBottomBarTheme theme = ByMeTooBottomBarTheme.of(context);
    final bool isLoading = status == ByMeTooStatus.loading;
    final bool isError = status == ByMeTooStatus.error;
    final bool enabled =
        onPressed != null && status != ByMeTooStatus.disabled && !isLoading;
    final bool looksDisabled = !enabled && !isLoading;

    final Color background = looksDisabled
        ? theme.createButtonDisabledColor
        : isError
        ? theme.errorColor
        : theme.createButtonColor;
    final Color foreground = isError
        ? theme.onErrorColor
        : looksDisabled
        ? theme.createButtonForegroundColor.withValues(
            alpha: theme.disabledOpacity,
          )
        : theme.createButtonForegroundColor;

    final String label = isError ? (statusMessage ?? tooltip) : tooltip;

    final Widget visual = isLoading
        ? SizedBox.square(
            dimension: theme.createButtonIconSize * 0.8,
            child: CircularProgressIndicator(
              strokeWidth: theme.borderWidth * 2.5,
              color: foreground,
            ),
          )
        : Icon(icon, size: theme.createButtonIconSize);

    // La etiqueta va dentro del botón para que se una a su nodo semántico
    // (lo que leen TalkBack/VoiceOver). El Tooltip queda solo como ayuda
    // visual (excludeFromSemantics) para que no se lea dos veces.
    final Widget child = Semantics(
      label: label,
      value: (isLoading || isError) ? statusMessage : null,
      liveRegion: isError,
      child: ExcludeSemantics(child: visual),
    );

    return Tooltip(
      message: label,
      excludeFromSemantics: true,
      child: AnimatedContainer(
        duration: theme.animationDuration,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            if (!looksDisabled)
              BoxShadow(
                color: isError ? theme.errorColor : theme.createButtonGlowColor,
                blurRadius: theme.createButtonGlowBlur,
                offset: Offset(0, theme.createButtonGlowBlur / 4),
              ),
          ],
        ),
        child: SizedBox.square(
        dimension: theme.createButtonSize,
        child: FloatingActionButton(
          onPressed: enabled ? onPressed : null,
          shape: const CircleBorder(),
          backgroundColor: background,
          foregroundColor: foreground,
          splashColor: theme.rippleColor,
          focusColor: theme.focusColor,
          hoverColor: theme.rippleColor.withValues(alpha: 0.4),
          elevation: looksDisabled ? 0 : theme.createButtonElevation,
          focusElevation: theme.createButtonElevation,
          hoverElevation: theme.createButtonElevation,
          highlightElevation: theme.createButtonPressedElevation,
          disabledElevation: looksDisabled ? 0 : theme.createButtonElevation,
          child: child,
        ),
      ),
      ),
    );
  }
}
