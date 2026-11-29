import '../../models/ticket.dart';

abstract class TicketRepository {
  Future<Ticket?> obtenerTicket(String id);

  Future<List<Ticket>> obtenerTicketsGrupo(String grupoId);

  Future<List<Ticket>> obtenerTicketsUsuario(String uid);

  Future<void> crearTicket(Ticket ticket);

  Future<void> actualizarTicket(Ticket ticket);

  Future<void> eliminarTicket(String id);
}
