
import 'package:flutter_test/flutter_test.dart';
import 'package:by_me_too/controllers/ticket_controller.dart';
import 'package:by_me_too/models/ticket.dart';
import 'package:by_me_too/repositories/fakes/ticket_repository_fake.dart';

void main() {
  late TicketRepositoryFake repositorio;
  late TicketController controller;

  final ticketPrueba = Ticket(
    id: 'ticket1',
    grupoId: 'grupo1',
    compradorUid: 'usuario1',
    tienda: 'Mercadona',
    productosIds: ['producto1'],
    total: 3.50,
    fechaCompra: DateTime(2026, 1, 1),
    cerrado: true,
  );

  setUp(() {
    repositorio = TicketRepositoryFake();
    controller = TicketController(repositorio: repositorio);
  });

  tearDown(() {
    controller.dispose();
  });

  test('Carga los tickets de un grupo', () async {
    await repositorio.crearTicket(ticketPrueba);

    await controller.cargarTicketsGrupo('grupo1');

    expect(controller.tickets.length, 1);
    expect(controller.tickets.first.tienda, 'Mercadona');
    expect(controller.cargando, false);
    expect(controller.error, null);
  });

  test('Carga los tickets de un usuario', () async {
    await repositorio.crearTicket(ticketPrueba);

    await controller.cargarTicketsUsuario('usuario1');

    expect(controller.tickets.length, 1);
    expect(controller.tickets.first.compradorUid, 'usuario1');
  });

  test('Crea un ticket correctamente', () async {
    await controller.crearTicket(ticketPrueba);

    final ticket = await repositorio.obtenerTicket('ticket1');

    expect(ticket?.tienda, 'Mercadona');
    expect(controller.tickets.length, 1);
  });

  test('Actualiza un ticket correctamente', () async {
    await repositorio.crearTicket(ticketPrueba);
    controller.tickets.add(ticketPrueba);

    final ticketActualizado = Ticket(
      id: 'ticket1',
      grupoId: 'grupo1',
      compradorUid: 'usuario1',
      tienda: 'Carrefour',
      productosIds: ['producto1'],
      total: 4.00,
      fechaCompra: DateTime(2026, 1, 1),
      cerrado: true,
    );

    await controller.actualizarTicket(ticketActualizado);

    expect(controller.tickets.first.tienda, 'Carrefour');
    expect(controller.tickets.first.total, 4.00);
  });

  test('Elimina un ticket correctamente', () async {
    await repositorio.crearTicket(ticketPrueba);
    controller.tickets.add(ticketPrueba);

    await controller.eliminarTicket('ticket1');

    expect(controller.tickets, isEmpty);
    expect(await repositorio.obtenerTicket('ticket1'), null);
  });

  test('Notifica los cambios a los widgets', () async {
    int notificaciones = 0;

    controller.addListener(() {
      notificaciones++;
    });

    await controller.crearTicket(ticketPrueba);

    expect(notificaciones, 1);
  });
}
