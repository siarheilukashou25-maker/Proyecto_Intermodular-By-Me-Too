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
///
/// Bug C-I03 (#166): con un doble toque rápido en `+`, el segundo toque caía
/// en la barrera del modal mientras la hoja aún subía y la cerraba. Ahora la
/// hoja no se deja cerrar (barrera ni botón Atrás) hasta que termina su
/// animación de entrada; después se cierra con normalidad.
class NewTicketSheet extends StatefulWidget {
  /// Crea el contenido.
  const NewTicketSheet({super.key});

  @override
  State<NewTicketSheet> createState() => _NewTicketSheetState();
}

class _NewTicketSheetState extends State<NewTicketSheet> {
  Animation<double>? _routeAnimation;
  bool _entered = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final Animation<double>? animation = ModalRoute.of(context)?.animation;
    if (animation != _routeAnimation) {
      _routeAnimation?.removeStatusListener(_onRouteStatus);
      _routeAnimation = animation;
      _routeAnimation?.addStatusListener(_onRouteStatus);
      _entered =
          animation == null || animation.status == AnimationStatus.completed;
    }
  }

  void _onRouteStatus(AnimationStatus status) {
    final bool entered = status == AnimationStatus.completed;
    if (entered && !_entered && mounted) {
      setState(() => _entered = true);
    }
  }

  @override
  void dispose() {
    _routeAnimation?.removeStatusListener(_onRouteStatus);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return PopScope(
      // Mientras la hoja sube, un toque en la barrera no la cierra.
      canPop: _entered,
      child: Padding(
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
      ),
    );
  }
}
