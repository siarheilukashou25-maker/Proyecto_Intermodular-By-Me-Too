
import 'package:flutter_test/flutter_test.dart';

import 'package:by_me_too/services/ticket_json_service.dart';
void main() {
  test('Debe procesar una lista de tickets correctamente', () async {
    final servicio = TicketJsonService();

    final datos = [
      {
        'id': '1',
        'grupoId': 'grupo1',
        'compradorUid': 'usuario1',
        'tienda': 'Mercadona',
        'productosIds': ['producto1', 'producto2'],
        'total': 25.50,
        'fechaCompra': '2026-11-29T18:00:00.000',
        'cerrado': false,
      },
      {
        'id': '2',
        'grupoId': 'grupo1',
        'compradorUid': 'usuario2',
        'tienda': 'Lidl',
        'productosIds': ['producto3'],
        'total': 10.0,
        'fechaCompra': '2026-11-29T19:00:00.000',
        'cerrado': true,
      },
    ];

    final tickets = await servicio.procesarTickets(datos);

    expect(tickets.length, 2);
    expect(tickets[0].tienda, 'Mercadona');
    expect(tickets[0].total, 25.50);
    expect(tickets[1].tienda, 'Lidl');
    expect(tickets[1].cerrado, true);
  });
}
