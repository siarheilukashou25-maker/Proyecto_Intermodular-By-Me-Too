import 'package:material_ui/material_ui.dart';

/// Estado vacío común de las secciones mientras no hay datos de Backend.
class SectionPlaceholder extends StatelessWidget {
  /// Crea el estado vacío.
  const SectionPlaceholder({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
  });

  /// Icono grande.
  final IconData icon;

  /// Título corto.
  final String title;

  /// Explicación de qué aparecerá aquí.
  final String message;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: theme.colorScheme.primary),
            const SizedBox(height: 16),
            Text(
              title,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
