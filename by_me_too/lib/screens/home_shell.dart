import 'package:material_ui/material_ui.dart';

import 'actividad_screen.dart';
import 'grupos_screen.dart';
import '../repositories/interfaces/grupo_repository.dart';
import 'new_ticket_sheet.dart';
import 'perfil_screen.dart';
import 'tickets_screen.dart';
import '../widgets/widgets.dart';

/// Pantalla principal con la barra inferior y las cuatro secciones.
///
/// Las secciones van en un [IndexedStack], así que al cambiar de pestaña no
/// se pierde lo que el usuario estaba haciendo (texto escrito, scroll…).
///
/// El índice activo vive en un [ValueNotifier] para que, cuando exista el
/// controller de Backend (T-3.4b), solo haya que pasarle ese notifier.
class HomeShell extends StatefulWidget {
  /// Crea la pantalla principal.
  const HomeShell({
    super.key,
    this.initialIndex = 0,
    this.gruposRepositorio,
    this.uid,
  });

  /// Pestaña con la que arranca (0 Grupos, 1 Tickets, 2 Actividad, 3 Perfil).
  final int initialIndex;

  /// Repositorio de grupos para [GruposScreen] (`null` = Firebase).
  final GrupoRepository? gruposRepositorio;

  /// Usuario actual para [GruposScreen] (`null` = el de Firebase Auth).
  final String? uid;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  late final ValueNotifier<int> _tab = ValueNotifier<int>(widget.initialIndex);
  bool _sheetOpen = false;

  late final List<Widget> _screens = [
    GruposScreen(repositorio: widget.gruposRepositorio, uid: widget.uid),
    const TicketsScreen(),
    const ActividadScreen(),
    const PerfilScreen(),
  ];

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  Future<void> _openNewTicket() async {
    if (_sheetOpen) {
      return; // Evita abrir dos hojas con un doble toque.
    }
    setState(() => _sheetOpen = true);
    await showNewTicketSheet(context);
    if (mounted) {
      setState(() => _sheetOpen = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: _tab,
      builder: (context, index, _) {
        return Scaffold(
          appBar: AppBar(
            title: Text(ByMeTooBottomBarDestination.defaults[index].label),
            centerTitle: false,
          ),
          body: IndexedStack(index: index, children: _screens),
          floatingActionButton: ByMeTooCreateButton(
            onPressed: _sheetOpen ? null : _openNewTicket,
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          bottomNavigationBar: ByMeTooBottomBar(
            selectedIndex: _tab,
            onDestinationSelected: (i) => _tab.value = i,
          ),
        );
      },
    );
  }
}
