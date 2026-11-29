import 'package:material_ui/material_ui.dart';

import 'bymetoo_bottom_bar_theme.dart';
import 'bymetoo_colors.dart';

/// Temas completos de la app ByMeToo (claro y oscuro) con la extensión
/// [ByMeTooBottomBarTheme] ya registrada.
abstract final class ByMeTooTheme {
  /// Tema claro: fondo `#FAFAFA`, superficie blanca y menta `#81DAAB`.
  static ThemeData light() => _build(
    brightness: Brightness.light,
    background: ByMeTooColors.background,
    surface: ByMeTooColors.surface,
    onSurface: ByMeTooColors.charcoal,
    error: ByMeTooColors.error,
    extension: ByMeTooBottomBarTheme.light(),
  );

  /// Tema oscuro equivalente.
  static ThemeData dark() => _build(
    brightness: Brightness.dark,
    background: ByMeTooColors.backgroundDark,
    surface: ByMeTooColors.surfaceDark,
    onSurface: ByMeTooColors.onSurfaceDark,
    error: ByMeTooColors.errorDark,
    extension: ByMeTooBottomBarTheme.dark(),
  );

  static ThemeData _build({
    required Brightness brightness,
    required Color background,
    required Color surface,
    required Color onSurface,
    required Color error,
    required ByMeTooBottomBarTheme extension,
  }) {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: ByMeTooColors.mint,
      brightness: brightness,
    ).copyWith(
      primary: ByMeTooColors.mint,
      onPrimary: ByMeTooColors.charcoal,
      surface: surface,
      onSurface: onSurface,
      error: error,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      extensions: <ThemeExtension<dynamic>>[extension],
    );
  }
}
