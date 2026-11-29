
import 'package:flutter_test/flutter_test.dart';
import 'package:by_me_too/controllers/usuario_controller.dart';
import 'package:by_me_too/models/usuario.dart';
import 'package:by_me_too/repositories/fakes/usuario_repository_fake.dart';

void main() {
  late UsuarioRepositoryFake repositorio;
  late UsuarioController controller;

  final usuarioPrueba = Usuario(
    uid: 'usuario1',
    nombre: 'Pablo',
    email: 'pablo@gmail.com',
    fechaRegistro: DateTime(2026, 1, 1),
  );

  setUp(() {
    repositorio = UsuarioRepositoryFake();
    controller = UsuarioController(repositorio: repositorio);
  });

  tearDown(() {
    controller.dispose();
  });

  test('Carga un usuario correctamente', () async {
    await repositorio.guardarUsuario(usuarioPrueba);

    await controller.cargarUsuario('usuario1');

    expect(controller.usuario?.nombre, 'Pablo');
    expect(controller.cargando, false);
    expect(controller.error, null);
  });

  test('Guarda un usuario correctamente', () async {
    await controller.guardarUsuario(usuarioPrueba);

    final usuario = await repositorio.obtenerUsuario('usuario1');

    expect(usuario?.nombre, 'Pablo');
    expect(controller.usuario?.uid, 'usuario1');
  });

  test('Actualiza un usuario correctamente', () async {
    await repositorio.guardarUsuario(usuarioPrueba);

    final usuarioActualizado = Usuario(
      uid: 'usuario1',
      nombre: 'Nuevo nombre',
      email: 'pablo@gmail.com',
      fechaRegistro: DateTime(2026, 1, 1),
    );

    await controller.actualizarUsuario(usuarioActualizado);

    expect(controller.usuario?.nombre, 'Nuevo nombre');
  });

  test('Elimina un usuario correctamente', () async {
    await repositorio.guardarUsuario(usuarioPrueba);

    await controller.eliminarUsuario('usuario1');

    final usuario = await repositorio.obtenerUsuario('usuario1');

    expect(usuario, null);
    expect(controller.usuario, null);
  });

  test('Notifica los cambios a los widgets', () async {
    int notificaciones = 0;

    controller.addListener(() {
      notificaciones++;
    });

    await controller.guardarUsuario(usuarioPrueba);

    expect(notificaciones, 1);
  });
}
