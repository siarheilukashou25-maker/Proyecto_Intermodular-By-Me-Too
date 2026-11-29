
import 'package:flutter_test/flutter_test.dart';
import 'package:by_me_too/models/ticket.dart';
import 'package:by_me_too/repositories/fakes/ticket_repository_fake.dart';

void main() {
  group('Pruebas de TicketRepositoryFake', () {
    late TicketRepositoryFake repositorio;
    late Ticket ticket;

    setUp(() {
      repositorio = TicketRepositoryFake();

      ticket = Ticket(
        id: 'ticket1',
        grupoId: 'grupo1',
        compradorUid: 'usuario1',
        tienda: 'Mercadona',
        productosIds: ['producto1', 'producto2'],
        total: 15.50,
        fechaCompra: DateTime(2026, 11, 29),
        cerrado: true,
      );
    });

    test('Debe crear y recuperar un ticket', () async {
      await repositorio.crearTicket(ticket);

      final resultado = await repositorio.obtenerTicket('ticket1');

      expect(resultado, isNotNull);
      expect(resultado!.tienda, 'Mercadona');
    });

    test('Debe obtener los tickets de un grupo', () async {
      await repositorio.crearTicket(ticket);

      final resultado = await repositorio.obtenerTicketsGrupo('grupo1');

      expect(resultado.length, 1);
      expect(resultado.first.id, 'ticket1');
    });

    test('Debe obtener los tickets de un usuario', () async {
      await repositorio.crearTicket(ticket);

      final resultado =
          await repositorio.obtenerTicketsUsuario('usuario1');

      expect(resultado.length, 1);
      expect(resultado.first.compradorUid, 'usuario1');
    });

    test('Debe actualizar un ticket', () async {
      await repositorio.crearTicket(ticket);

      final actualizado = Ticket(
        id: 'ticket1',
        grupoId: 'grupo1',
        compradorUid: 'usuario1',
        tienda: 'Carrefour',
        productosIds: ['producto1', 'producto2'],
        total: 20.00,
        fechaCompra: DateTime(2026, 11, 29),
        cerrado: true,
      );

      await repositorio.actualizarTicket(actualizado);

      final resultado = await repositorio.obtenerTicket('ticket1');

      expect(resultado!.tienda, 'Carrefour');
      expect(resultado.total, 20.00);
    });

    test('Debe eliminar un ticket', () async {
      await repositorio.crearTicket(ticket);
      await repositorio.eliminarTicket('ticket1');

      final resultado = await repositorio.obtenerTicket('ticket1');

      expect(resultado, isNull);
    });
  });
}
