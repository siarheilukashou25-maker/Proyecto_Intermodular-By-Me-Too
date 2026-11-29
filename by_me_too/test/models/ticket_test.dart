
import 'package:flutter_test/flutter_test.dart';
import 'package:by_me_too/models/ticket.dart';

void main() {
  group('Pruebas del modelo Ticket', () {
    final ticket = Ticket(
      id: 'ticket1',
      grupoId: 'grupo1',
      compradorUid: 'usuario1',
      tienda: 'Mercadona',
      productosIds: ['producto1', 'producto2'],
      total: 15.50,
      fechaCompra: DateTime(2026, 11, 29),
      cerrado: true,
    );

    test('Debe crear un ticket correctamente', () {
      expect(ticket.id, 'ticket1');
      expect(ticket.tienda, 'Mercadona');
      expect(ticket.total, 15.50);
      expect(ticket.productosIds.length, 2);
    });

    test('Debe convertir un ticket a JSON', () {
      final json = ticket.toJson();

      expect(json['id'], 'ticket1');
      expect(json['tienda'], 'Mercadona');
      expect(json['total'], 15.50);
      expect(json['cerrado'], true);
    });

    test('Debe recuperar un ticket desde JSON', () {
      final json = ticket.toJson();
      final ticketRecuperado = Ticket.fromJson(json);

      expect(ticketRecuperado.id, ticket.id);
      expect(ticketRecuperado.tienda, ticket.tienda);
      expect(ticketRecuperado.total, ticket.total);
      expect(ticketRecuperado.productosIds, ticket.productosIds);
    });

    test('No debe permitir una tienda vacía', () {
      expect(
        () => Ticket(
          id: 'ticket1',
          grupoId: 'grupo1',
          compradorUid: 'usuario1',
          tienda: '',
          productosIds: ['producto1'],
          total: 10,
          fechaCompra: DateTime.now(),
          cerrado: true,
        ),
        throwsArgumentError,
      );
    });

    test('No debe permitir un ticket sin productos', () {
      expect(
        () => Ticket(
          id: 'ticket1',
          grupoId: 'grupo1',
          compradorUid: 'usuario1',
          tienda: 'Mercadona',
          productosIds: [],
          total: 10,
          fechaCompra: DateTime.now(),
          cerrado: true,
        ),
        throwsArgumentError,
      );
    });
  });
}
