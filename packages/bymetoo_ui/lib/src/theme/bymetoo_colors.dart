import 'package:material_ui/material_ui.dart';

/// Paleta corporativa de ByMeToo (maqueta de Diseño de Interfaces).
///
/// Estos valores solo se usan para construir los temas
/// ([ByMeTooBottomBarTheme.light], [ByMeTooBottomBarTheme.dark] y
/// `ByMeTooTheme`). Los widgets nunca leen esta clase directamente: leen el
/// tema, para poder cambiar de aspecto sin tocar su código.
abstract final class ByMeTooColors {
  /// Superficie de la barra inferior: blanco puro.
  static const Color surface = Color(0xFFFFFFFF);

  /// Fondo general de la app.
  static const Color background = Color(0xFFFAFAFA);

  /// Bordes sutiles, ripple y botón deshabilitado.
  static const Color outline = Color(0xFFE2E8E5);

  /// Verde menta corporativo (botón `+` y píldora de selección).
  static const Color mint = Color(0xFF81DAAB);

  /// Negro carbón para iconos y textos activos.
  static const Color charcoal = Color(0xFF1A202C);

  /// Gris neutro para destinos inactivos (contraste ≈ 5,7:1 sobre blanco).
  static const Color neutral = Color(0xFF5F6B66);

  /// Rojo de error.
  static const Color error = Color(0xFFD64545);

  // ---- Variantes para el tema oscuro ----

  /// Superficie de la barra en tema oscuro.
  static const Color surfaceDark = Color(0xFF1E2421);

  /// Fondo general en tema oscuro.
  static const Color backgroundDark = Color(0xFF121614);

  /// Bordes en tema oscuro.
  static const Color outlineDark = Color(0xFF3A4440);

  /// Texto activo en tema oscuro.
  static const Color onSurfaceDark = Color(0xFFF1F5F3);

  /// Gris neutro para destinos inactivos en tema oscuro.
  static const Color neutralDark = Color(0xFFA9B5AF);

  /// Rojo de error en tema oscuro.
  static const Color errorDark = Color(0xFFFF8A80);
}
