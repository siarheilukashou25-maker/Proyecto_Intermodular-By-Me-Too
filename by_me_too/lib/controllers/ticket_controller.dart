
import 'package:material_ui/material_ui.dart';
import '../models/ticket.dart';
import '../repositories/interfaces/ticket_repository.dart';

class TicketController extends ChangeNotifier {
  final TicketRepository repositorio;

  List<Ticket> tickets = [];
  bool cargando = false;
  String? error;

  TicketController({
    required this.repositorio,
  });

  Future<void> cargarTicketsGrupo(String grupoId) async {
    cargando = true;
    error = null;
    notifyListeners();

    try {
      tickets = await repositorio.obtenerTicketsGrupo(grupoId);
    } catch (e) {
      error = 'Error al cargar los tickets: $e';
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  Future<void> cargarTicketsUsuario(String uid) async {
    cargando = true;
    error = null;
    notifyListeners();

    try {
      tickets = await repositorio.obtenerTicketsUsuario(uid);
    } catch (e) {
      error = 'Error al cargar los tickets: $e';
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  Future<void> crearTicket(Ticket ticket) async {
    try {
      await repositorio.crearTicket(ticket);
      tickets.add(ticket);
      error = null;
      notifyListeners();
    } catch (e) {
      error = 'Error al crear el ticket: $e';
      notifyListeners();
    }
  }

  Future<void> actualizarTicket(Ticket ticketActualizado) async {
    try {
      await repositorio.actualizarTicket(ticketActualizado);

      final indice = tickets.indexWhere(
        (ticket) => ticket.id == ticketActualizado.id,
      );

      if (indice != -1) {
        tickets[indice] = ticketActualizado;
      }

      error = null;
      notifyListeners();
    } catch (e) {
      error = 'Error al actualizar el ticket: $e';
      notifyListeners();
    }
  }

  Future<void> eliminarTicket(String id) async {
    try {
      await repositorio.eliminarTicket(id);

      tickets.removeWhere((ticket) => ticket.id == id);

      error = null;
      notifyListeners();
    } catch (e) {
      error = 'Error al eliminar el ticket: $e';
      notifyListeners();
    }
  }
}
