
import 'dart:isolate';

import '../models/ticket.dart';

class TicketJsonService {
  Future<List<Ticket>> procesarTickets(
    List<Map<String, dynamic>> datos,
  ) async {
    return await Isolate.run(() {
      return datos.map((json) {
        return Ticket.fromJson(json);
      }).toList();
    });
  }
}
