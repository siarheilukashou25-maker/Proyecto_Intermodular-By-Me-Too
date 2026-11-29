
import '../../models/ticket.dart';
import '../interfaces/ticket_repository.dart';

class TicketRepositoryFake implements TicketRepository {
  final Map<String, Ticket> _tickets = {};

  @override
  Future<Ticket?> obtenerTicket(String id) async {
    return _tickets[id];
  }

  @override
  Future<List<Ticket>> obtenerTicketsGrupo(String grupoId) async {
    return _tickets.values.where((ticket) {
      return ticket.grupoId == grupoId;
    }).toList();
  }

  @override
  Future<List<Ticket>> obtenerTicketsUsuario(String uid) async {
    return _tickets.values.where((ticket) {
      return ticket.compradorUid == uid;
    }).toList();
  }

  @override
  Future<void> crearTicket(Ticket ticket) async {
    _tickets[ticket.id] = ticket;
  }

  @override
  Future<void> actualizarTicket(Ticket ticket) async {
    if (!_tickets.containsKey(ticket.id)) {
      throw Exception('El ticket no existe');
    }

    _tickets[ticket.id] = ticket;
  }

  @override
  Future<void> eliminarTicket(String id) async {
    _tickets.remove(id);
  }
}
