import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

import 'bymetoo_colors.dart';

/// Tokens visuales de [ByMeTooBottomBar] y [ByMeTooCreateButton].
///
/// Todos los colores, tamaños y radios de los dos widgets salen de aquí, no
/// del método `build`. Para cambiar el aspecto basta con registrar otra
/// instancia en `ThemeData.extensions`:
///
/// ```dart
/// ThemeData(
///   extensions: [ByMeTooBottomBarTheme.light()],
/// )
/// ```
///
/// Si el tema no tiene la extensión, [ByMeTooBottomBarTheme.of] usa
/// [ByMeTooBottomBarTheme.light] o [ByMeTooBottomBarTheme.dark] según el
/// brillo del tema.
@immutable
class ByMeTooBottomBarTheme extends ThemeExtension<ByMeTooBottomBarTheme> {
  /// Crea un tema con todos los tokens. Normalmente se usa
  /// [ByMeTooBottomBarTheme.light] o [ByMeTooBottomBarTheme.dark] y
  /// [copyWith] para cambiar alguno.
  const ByMeTooBottomBarTheme({
    required this.barColor,
    required this.borderColor,
    required this.borderWidth,
    required this.barHeight,
    required this.barPadding,
    required this.barElevation,
    required this.shadowColor,
    required this.barShadowColor,
    required this.barShadowBlur,
    required this.barShadowOffsetY,
    required this.notchMargin,
    required this.shoulderRadius,
    required this.centerGapWidth,
    required this.selectedContainerColor,
    required this.selectedForegroundColor,
    required this.unselectedForegroundColor,
    required this.rippleColor,
    required this.focusColor,
    required this.destinationRadius,
    required this.destinationPadding,
    required this.minTapTarget,
    required this.iconSize,
    required this.iconLabelSpacing,
    required this.labelStyle,
    required this.selectedLabelStyle,
    required this.maxLabelTextScale,
    required this.disabledOpacity,
    required this.badgeColor,
    required this.badgeTextColor,
    required this.errorColor,
    required this.onErrorColor,
    required this.progressColor,
    required this.createButtonColor,
    required this.createButtonForegroundColor,
    required this.createButtonDisabledColor,
    required this.createButtonSize,
    required this.createButtonIconSize,
    required this.createButtonElevation,
    required this.createButtonPressedElevation,
    required this.createButtonGlowColor,
    required this.createButtonGlowBlur,
    required this.animationDuration,
  });

  /// Tema claro de la maqueta: barra blanca, borde `#E2E8E5`, menta `#81DAAB`.
  factory ByMeTooBottomBarTheme.light() => _base(
    barColor: ByMeTooColors.surface,
    borderColor: ByMeTooColors.outline,
    selectedContainerColor: ByMeTooColors.mint.withValues(alpha: 0.18),
    selectedForegroundColor: ByMeTooColors.charcoal,
    unselectedForegroundColor: ByMeTooColors.neutral,
    rippleColor: ByMeTooColors.outline,
    focusColor: ByMeTooColors.mint.withValues(alpha: 0.30),
    badgeColor: ByMeTooColors.error,
    badgeTextColor: ByMeTooColors.surface,
    errorColor: ByMeTooColors.error,
    onErrorColor: ByMeTooColors.surface,
    progressColor: ByMeTooColors.mint,
    createButtonColor: ByMeTooColors.mint,
    createButtonForegroundColor: ByMeTooColors.charcoal,
    createButtonDisabledColor: ByMeTooColors.outline,
    shadowColor: ByMeTooColors.charcoal.withValues(alpha: 0.18),
    barShadowColor: ByMeTooColors.charcoal.withValues(alpha: 0.10),
    createButtonGlowColor: ByMeTooColors.mint.withValues(alpha: 0.55),
  );

  /// Variante oscura con el mismo menta y contraste suficiente.
  factory ByMeTooBottomBarTheme.dark() => _base(
    barColor: ByMeTooColors.surfaceDark,
    borderColor: ByMeTooColors.outlineDark,
    selectedContainerColor: ByMeTooColors.mint.withValues(alpha: 0.22),
    selectedForegroundColor: ByMeTooColors.onSurfaceDark,
    unselectedForegroundColor: ByMeTooColors.neutralDark,
    rippleColor: ByMeTooColors.outlineDark,
    focusColor: ByMeTooColors.mint.withValues(alpha: 0.35),
    badgeColor: ByMeTooColors.errorDark,
    badgeTextColor: ByMeTooColors.charcoal,
    errorColor: ByMeTooColors.errorDark,
    onErrorColor: ByMeTooColors.charcoal,
    progressColor: ByMeTooColors.mint,
    createButtonColor: ByMeTooColors.mint,
    createButtonForegroundColor: ByMeTooColors.charcoal,
    createButtonDisabledColor: ByMeTooColors.outlineDark,
    shadowColor: const Color(0xFF000000),
    barShadowColor: const Color(0xFF000000).withValues(alpha: 0.45),
    createButtonGlowColor: ByMeTooColors.mint.withValues(alpha: 0.35),
  );

  /// Tamaños, radios y tiempos comunes a los dos temas.
  static ByMeTooBottomBarTheme _base({
    required Color barColor,
    required Color borderColor,
    required Color selectedContainerColor,
    required Color selectedForegroundColor,
    required Color unselectedForegroundColor,
    required Color rippleColor,
    required Color focusColor,
    required Color badgeColor,
    required Color badgeTextColor,
    required Color errorColor,
    required Color onErrorColor,
    required Color progressColor,
    required Color createButtonColor,
    required Color createButtonForegroundColor,
    required Color createButtonDisabledColor,
    required Color shadowColor,
    required Color barShadowColor,
    required Color createButtonGlowColor,
  }) {
    return ByMeTooBottomBarTheme(
      barColor: barColor,
      borderColor: borderColor,
      borderWidth: 1,
      barHeight: 76,
      barPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      barElevation: 0,
      shadowColor: shadowColor,
      barShadowColor: barShadowColor,
      barShadowBlur: 18,
      barShadowOffsetY: -3,
      notchMargin: 6,
      shoulderRadius: 10,
      centerGapWidth: 88,
      selectedContainerColor: selectedContainerColor,
      selectedForegroundColor: selectedForegroundColor,
      unselectedForegroundColor: unselectedForegroundColor,
      rippleColor: rippleColor,
      focusColor: focusColor,
      destinationRadius: const BorderRadius.all(Radius.circular(14)),
      destinationPadding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      minTapTarget: 48,
      iconSize: 26,
      iconLabelSpacing: 2,
      labelStyle: TextStyle(
        fontSize: 13,
        height: 1.2,
        fontWeight: FontWeight.w400,
        color: unselectedForegroundColor,
      ),
      selectedLabelStyle: TextStyle(
        fontSize: 13,
        height: 1.2,
        fontWeight: FontWeight.w700,
        color: selectedForegroundColor,
      ),
      maxLabelTextScale: 1.3,
      disabledOpacity: 0.38,
      badgeColor: badgeColor,
      badgeTextColor: badgeTextColor,
      errorColor: errorColor,
      onErrorColor: onErrorColor,
      progressColor: progressColor,
      createButtonColor: createButtonColor,
      createButtonForegroundColor: createButtonForegroundColor,
      createButtonDisabledColor: createButtonDisabledColor,
      createButtonSize: 60,
      createButtonIconSize: 32,
      createButtonElevation: 2,
      createButtonPressedElevation: 8,
      createButtonGlowColor: createButtonGlowColor,
      createButtonGlowBlur: 18,
      animationDuration: const Duration(milliseconds: 200),
    );
  }

  /// Devuelve la extensión registrada en el tema o, si no hay, la
  /// predeterminada según el brillo (claro u oscuro).
  static ByMeTooBottomBarTheme of(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return theme.extension<ByMeTooBottomBarTheme>() ??
        (theme.brightness == Brightness.dark
            ? ByMeTooBottomBarTheme.dark()
            : ByMeTooBottomBarTheme.light());
  }

  // ---------------------------------------------------------------- Barra

  /// Color de la superficie de la barra (`#FFFFFF`).
  final Color barColor;

  /// Color del borde superior que sigue la curva (`#E2E8E5`).
  final Color borderColor;

  /// Grosor del borde superior.
  final double borderWidth;

  /// Alto de la barra sin contar la zona segura inferior.
  final double barHeight;

  /// Relleno interior de la barra.
  final EdgeInsetsGeometry barPadding;

  /// Elevación (sombra) de la barra.
  final double barElevation;

  /// Color de la sombra de la barra y del botón.
  final Color shadowColor;

  /// Color de la sombra suave que sube desde el borde superior de la barra
  /// (y rodea la curva central) para separarla del contenido.
  final Color barShadowColor;

  /// Desenfoque de esa sombra.
  final double barShadowBlur;

  /// Desplazamiento vertical de esa sombra (negativo = hacia arriba).
  final double barShadowOffsetY;

  /// Margen uniforme entre el botón `+` y la curva que lo abraza.
  final double notchMargin;

  /// Radio de los "hombros" que unen la curva con el borde recto.
  final double shoulderRadius;

  /// Hueco central reservado para el botón `+`.
  final double centerGapWidth;

  // ------------------------------------------------------------- Destinos

  /// Fondo de la píldora del destino activo (menta al ~18 %).
  final Color selectedContainerColor;

  /// Icono y texto del destino activo (`#1A202C`).
  final Color selectedForegroundColor;

  /// Icono y texto de los destinos inactivos (gris neutro).
  final Color unselectedForegroundColor;

  /// Color del ripple al pulsar (`#E2E8E5`).
  final Color rippleColor;

  /// Color del resaltado cuando un destino tiene el foco de teclado.
  final Color focusColor;

  /// Radio de la píldora y del ripple (14).
  final BorderRadius destinationRadius;

  /// Relleno interior de la píldora.
  final EdgeInsetsGeometry destinationPadding;

  /// Área táctil mínima de cada destino (48 × 48 dp).
  final double minTapTarget;

  /// Tamaño de los iconos de los destinos.
  final double iconSize;

  /// Espacio vertical entre icono y etiqueta.
  final double iconLabelSpacing;

  /// Estilo de la etiqueta inactiva.
  final TextStyle labelStyle;

  /// Estilo de la etiqueta activa (negrita).
  final TextStyle selectedLabelStyle;

  /// Escala de texto máxima de las etiquetas, para que no haya overflow con
  /// el texto grande del sistema.
  final double maxLabelTextScale;

  /// Opacidad del estado deshabilitado (~38 %).
  final double disabledOpacity;

  /// Fondo de la insignia de notificaciones.
  final Color badgeColor;

  /// Texto de la insignia de notificaciones.
  final Color badgeTextColor;

  // -------------------------------------------------------------- Estados

  /// Color del estado de error.
  final Color errorColor;

  /// Color del contenido sobre [errorColor].
  final Color onErrorColor;

  /// Color de los indicadores de carga.
  final Color progressColor;

  // ----------------------------------------------------------- Botón `+`

  /// Fondo del botón `+` (`#81DAAB`).
  final Color createButtonColor;

  /// Icono del botón `+` (`#1A202C`).
  final Color createButtonForegroundColor;

  /// Fondo del botón `+` deshabilitado (`#E2E8E5`).
  final Color createButtonDisabledColor;

  /// Diámetro del botón `+` (56 dp, FAB estándar).
  final double createButtonSize;

  /// Tamaño del icono `+`.
  final double createButtonIconSize;

  /// Elevación del botón en reposo.
  final double createButtonElevation;

  /// Elevación del botón mientras se pulsa.
  final double createButtonPressedElevation;

  /// Color del brillo (sombra de color) alrededor del botón `+`.
  final Color createButtonGlowColor;

  /// Desenfoque de ese brillo.
  final double createButtonGlowBlur;

  /// Duración de las animaciones de cambio de estado.
  final Duration animationDuration;

  @override
  ByMeTooBottomBarTheme copyWith({
    Color? barColor,
    Color? borderColor,
    double? borderWidth,
    double? barHeight,
    EdgeInsetsGeometry? barPadding,
    double? barElevation,
    Color? shadowColor,
    Color? barShadowColor,
    double? barShadowBlur,
    double? barShadowOffsetY,
    double? notchMargin,
    double? shoulderRadius,
    double? centerGapWidth,
    Color? selectedContainerColor,
    Color? selectedForegroundColor,
    Color? unselectedForegroundColor,
    Color? rippleColor,
    Color? focusColor,
    BorderRadius? destinationRadius,
    EdgeInsetsGeometry? destinationPadding,
    double? minTapTarget,
    double? iconSize,
    double? iconLabelSpacing,
    TextStyle? labelStyle,
    TextStyle? selectedLabelStyle,
    double? maxLabelTextScale,
    double? disabledOpacity,
    Color? badgeColor,
    Color? badgeTextColor,
    Color? errorColor,
    Color? onErrorColor,
    Color? progressColor,
    Color? createButtonColor,
    Color? createButtonForegroundColor,
    Color? createButtonDisabledColor,
    double? createButtonSize,
    double? createButtonIconSize,
    double? createButtonElevation,
    double? createButtonPressedElevation,
    Color? createButtonGlowColor,
    double? createButtonGlowBlur,
    Duration? animationDuration,
  }) {
    return ByMeTooBottomBarTheme(
      barColor: barColor ?? this.barColor,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      barHeight: barHeight ?? this.barHeight,
      barPadding: barPadding ?? this.barPadding,
      barElevation: barElevation ?? this.barElevation,
      shadowColor: shadowColor ?? this.shadowColor,
      barShadowColor: barShadowColor ?? this.barShadowColor,
      barShadowBlur: barShadowBlur ?? this.barShadowBlur,
      barShadowOffsetY: barShadowOffsetY ?? this.barShadowOffsetY,
      notchMargin: notchMargin ?? this.notchMargin,
      shoulderRadius: shoulderRadius ?? this.shoulderRadius,
      centerGapWidth: centerGapWidth ?? this.centerGapWidth,
      selectedContainerColor:
          selectedContainerColor ?? this.selectedContainerColor,
      selectedForegroundColor:
          selectedForegroundColor ?? this.selectedForegroundColor,
      unselectedForegroundColor:
          unselectedForegroundColor ?? this.unselectedForegroundColor,
      rippleColor: rippleColor ?? this.rippleColor,
      focusColor: focusColor ?? this.focusColor,
      destinationRadius: destinationRadius ?? this.destinationRadius,
      destinationPadding: destinationPadding ?? this.destinationPadding,
      minTapTarget: minTapTarget ?? this.minTapTarget,
      iconSize: iconSize ?? this.iconSize,
      iconLabelSpacing: iconLabelSpacing ?? this.iconLabelSpacing,
      labelStyle: labelStyle ?? this.labelStyle,
      selectedLabelStyle: selectedLabelStyle ?? this.selectedLabelStyle,
      maxLabelTextScale: maxLabelTextScale ?? this.maxLabelTextScale,
      disabledOpacity: disabledOpacity ?? this.disabledOpacity,
      badgeColor: badgeColor ?? this.badgeColor,
      badgeTextColor: badgeTextColor ?? this.badgeTextColor,
      errorColor: errorColor ?? this.errorColor,
      onErrorColor: onErrorColor ?? this.onErrorColor,
      progressColor: progressColor ?? this.progressColor,
      createButtonColor: createButtonColor ?? this.createButtonColor,
      createButtonForegroundColor:
          createButtonForegroundColor ?? this.createButtonForegroundColor,
      createButtonDisabledColor:
          createButtonDisabledColor ?? this.createButtonDisabledColor,
      createButtonSize: createButtonSize ?? this.createButtonSize,
      createButtonIconSize: createButtonIconSize ?? this.createButtonIconSize,
      createButtonElevation:
          createButtonElevation ?? this.createButtonElevation,
      createButtonPressedElevation:
          createButtonPressedElevation ?? this.createButtonPressedElevation,
      createButtonGlowColor:
          createButtonGlowColor ?? this.createButtonGlowColor,
      createButtonGlowBlur: createButtonGlowBlur ?? this.createButtonGlowBlur,
      animationDuration: animationDuration ?? this.animationDuration,
    );
  }

  @override
  ByMeTooBottomBarTheme lerp(
    covariant ThemeExtension<ByMeTooBottomBarTheme>? other,
    double t,
  ) {
    if (other is! ByMeTooBottomBarTheme) {
      return this;
    }
    Color c(Color a, Color b) => Color.lerp(a, b, t)!;
    double d(double a, double b) => lerpDouble(a, b, t)!;
    return ByMeTooBottomBarTheme(
      barColor: c(barColor, other.barColor),
      borderColor: c(borderColor, other.borderColor),
      borderWidth: d(borderWidth, other.borderWidth),
      barHeight: d(barHeight, other.barHeight),
      barPadding: EdgeInsetsGeometry.lerp(barPadding, other.barPadding, t)!,
      barElevation: d(barElevation, other.barElevation),
      shadowColor: c(shadowColor, other.shadowColor),
      barShadowColor: c(barShadowColor, other.barShadowColor),
      barShadowBlur: d(barShadowBlur, other.barShadowBlur),
      barShadowOffsetY: d(barShadowOffsetY, other.barShadowOffsetY),
      notchMargin: d(notchMargin, other.notchMargin),
      shoulderRadius: d(shoulderRadius, other.shoulderRadius),
      centerGapWidth: d(centerGapWidth, other.centerGapWidth),
      selectedContainerColor: c(
        selectedContainerColor,
        other.selectedContainerColor,
      ),
      selectedForegroundColor: c(
        selectedForegroundColor,
        other.selectedForegroundColor,
      ),
      unselectedForegroundColor: c(
        unselectedForegroundColor,
        other.unselectedForegroundColor,
      ),
      rippleColor: c(rippleColor, other.rippleColor),
      focusColor: c(focusColor, other.focusColor),
      destinationRadius: BorderRadius.lerp(
        destinationRadius,
        other.destinationRadius,
        t,
      )!,
      destinationPadding: EdgeInsetsGeometry.lerp(
        destinationPadding,
        other.destinationPadding,
        t,
      )!,
      minTapTarget: d(minTapTarget, other.minTapTarget),
      iconSize: d(iconSize, other.iconSize),
      iconLabelSpacing: d(iconLabelSpacing, other.iconLabelSpacing),
      labelStyle: TextStyle.lerp(labelStyle, other.labelStyle, t)!,
      selectedLabelStyle: TextStyle.lerp(
        selectedLabelStyle,
        other.selectedLabelStyle,
        t,
      )!,
      maxLabelTextScale: d(maxLabelTextScale, other.maxLabelTextScale),
      disabledOpacity: d(disabledOpacity, other.disabledOpacity),
      badgeColor: c(badgeColor, other.badgeColor),
      badgeTextColor: c(badgeTextColor, other.badgeTextColor),
      errorColor: c(errorColor, other.errorColor),
      onErrorColor: c(onErrorColor, other.onErrorColor),
      progressColor: c(progressColor, other.progressColor),
      createButtonColor: c(createButtonColor, other.createButtonColor),
      createButtonForegroundColor: c(
        createButtonForegroundColor,
        other.createButtonForegroundColor,
      ),
      createButtonDisabledColor: c(
        createButtonDisabledColor,
        other.createButtonDisabledColor,
      ),
      createButtonSize: d(createButtonSize, other.createButtonSize),
      createButtonIconSize: d(createButtonIconSize, other.createButtonIconSize),
      createButtonElevation: d(
        createButtonElevation,
        other.createButtonElevation,
      ),
      createButtonPressedElevation: d(
        createButtonPressedElevation,
        other.createButtonPressedElevation,
      ),
      createButtonGlowColor: c(
        createButtonGlowColor,
        other.createButtonGlowColor,
      ),
      createButtonGlowBlur: d(createButtonGlowBlur, other.createButtonGlowBlur),
      animationDuration: t < 0.5 ? animationDuration : other.animationDuration,
    );
  }
}
