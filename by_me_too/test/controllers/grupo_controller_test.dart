
import 'package:flutter_test/flutter_test.dart';
import 'package:by_me_too/controllers/grupo_controller.dart';
import 'package:by_me_too/models/grupo.dart';
import 'package:by_me_too/repositories/fakes/grupo_repository_fake.dart';

void main() {
  late GrupoRepositoryFake repositorio;
  late GrupoController controller;

  final grupoPrueba = Grupo(
    id: 'grupo1',
    nombre: 'Compra compartida',
    creadorUid: 'usuario1',
    miembros: ['usuario1', 'usuario2'],
    fechaCreacion: DateTime(2026, 1, 1),
  );

  setUp(() {
    repositorio = GrupoRepositoryFake();
    controller = GrupoController(repositorio: repositorio);
  });

  tearDown(() {
    controller.dispose();
  });

  test('Carga los grupos de un usuario', () async {
    await repositorio.crearGrupo(grupoPrueba);

    await controller.cargarGruposUsuario('usuario1');

    expect(controller.grupos.length, 1);
    expect(controller.grupos.first.nombre, 'Compra compartida');
    expect(controller.cargando, false);
    expect(controller.error, null);
  });

  test('Crea un grupo correctamente', () async {
    await controller.crearGrupo(grupoPrueba);

    final grupo = await repositorio.obtenerGrupo('grupo1');

    expect(grupo?.nombre, 'Compra compartida');
    expect(controller.grupos.length, 1);
  });

  test('Actualiza un grupo correctamente', () async {
    await repositorio.crearGrupo(grupoPrueba);
    controller.grupos.add(grupoPrueba);

    final grupoActualizado = Grupo(
      id: 'grupo1',
      nombre: 'Nuevo nombre',
      creadorUid: 'usuario1',
      miembros: ['usuario1', 'usuario2'],
      fechaCreacion: DateTime(2026, 1, 1),
    );

    await controller.actualizarGrupo(grupoActualizado);

    expect(controller.grupos.first.nombre, 'Nuevo nombre');
  });

  test('Elimina un grupo correctamente', () async {
    await repositorio.crearGrupo(grupoPrueba);
    controller.grupos.add(grupoPrueba);

    await controller.eliminarGrupo('grupo1');

    expect(controller.grupos, isEmpty);
    expect(await repositorio.obtenerGrupo('grupo1'), null);
  });

  test('Notifica los cambios a los widgets', () async {
    int notificaciones = 0;

    controller.addListener(() {
      notificaciones++;
    });

    await controller.crearGrupo(grupoPrueba);

    expect(notificaciones, 1);
  });
}
