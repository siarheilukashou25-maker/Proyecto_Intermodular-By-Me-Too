import 'package:material_ui/material_ui.dart';

/// Abre la hoja modal de "Nuevo ticket" con transición vertical.
///
/// Por ahora es un esqueleto: el formulario completo del ticket (productos,
/// para quién es cada uno, reparto) es otra tarea. Aquí solo se comprueba la
/// navegación desde el botón `+`.
Future<void> showNewTicketSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (context) => const NewTicketSheet(),
  );
}

/// Contenido de la hoja "Nuevo ticket".
class NewTicketSheet extends StatelessWidget {
  /// Crea el contenido.
  const NewTicketSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Nuevo ticket', style: theme.textTheme.titleLarge),
          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Tienda',
              prefixIcon: Icon(Icons.storefront_outlined),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Aquí irá el formulario del ticket: productos, precio y para '
            'quién es cada uno.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }
}
