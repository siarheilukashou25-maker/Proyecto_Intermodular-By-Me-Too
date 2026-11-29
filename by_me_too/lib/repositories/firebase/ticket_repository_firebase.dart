
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/ticket.dart';
import '../../services/ticket_json_service.dart';
import '../interfaces/ticket_repository.dart';

class TicketRepositoryFirebase implements TicketRepository {
  final FirebaseFirestore firestore;
  final TicketJsonService servicioJson = TicketJsonService();

  TicketRepositoryFirebase({
    FirebaseFirestore? firestore,
  }) : firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get tickets =>
      firestore.collection('tickets');

  Future<List<Ticket>> _convertirTickets(
    List<Map<String, dynamic>> datos,
  ) async {
    if (datos.length >= 500) {
      return await servicioJson.procesarTickets(datos);
    }

    return datos.map((json) {
      return Ticket.fromJson(json);
    }).toList();
  }

  @override
  Future<Ticket?> obtenerTicket(String id) async {
    final documento = await tickets.doc(id).get();

    if (!documento.exists) {
      return null;
    }

    return Ticket.fromJson(documento.data()!);
  }

  @override
  Future<List<Ticket>> obtenerTicketsGrupo(String grupoId) async {
    final consulta = await tickets
        .where('grupoId', isEqualTo: grupoId)
        .get();

    final datos = consulta.docs.map((documento) {
      return documento.data();
    }).toList();

    return await _convertirTickets(datos);
  }

  @override
  Future<List<Ticket>> obtenerTicketsUsuario(String uid) async {
    final consulta = await tickets
        .where('compradorUid', isEqualTo: uid)
        .get();

    final datos = consulta.docs.map((documento) {
      return documento.data();
    }).toList();

    return await _convertirTickets(datos);
  }

  @override
  Future<void> crearTicket(Ticket ticket) async {
    await tickets.doc(ticket.id).set(ticket.toJson());
  }

  @override
  Future<void> actualizarTicket(Ticket ticket) async {
    await tickets.doc(ticket.id).update(ticket.toJson());
  }

  @override
  Future<void> eliminarTicket(String id) async {
    await tickets.doc(id).delete();
  }
}
