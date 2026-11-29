
import 'package:flutter_test/flutter_test.dart';
import 'package:by_me_too/models/usuario.dart';
import 'package:by_me_too/repositories/fakes/usuario_repository_fake.dart';

void main() {
  group('Pruebas de UsuarioRepositoryFake', () {
    late UsuarioRepositoryFake repositorio;
    late Usuario usuario;

    setUp(() {
      repositorio = UsuarioRepositoryFake();

      usuario = Usuario(
        uid: 'usuario1',
        nombre: 'Pablo',
        email: 'pablo@email.com',
        fechaRegistro: DateTime(2026, 11, 29),
      );
    });

    test('Debe guardar y recuperar un usuario', () async {
      await repositorio.guardarUsuario(usuario);

      final resultado = await repositorio.obtenerUsuario('usuario1');

      expect(resultado, isNotNull);
      expect(resultado!.nombre, 'Pablo');
    });

    test('Debe devolver null si el usuario no existe', () async {
      final resultado = await repositorio.obtenerUsuario('inexistente');

      expect(resultado, isNull);
    });

    test('Debe actualizar un usuario', () async {
      await repositorio.guardarUsuario(usuario);

      final usuarioActualizado = Usuario(
        uid: 'usuario1',
        nombre: 'Pablo actualizado',
        email: 'pablo@email.com',
        fechaRegistro: DateTime(2026, 11, 29),
      );

      await repositorio.actualizarUsuario(usuarioActualizado);

      final resultado = await repositorio.obtenerUsuario('usuario1');

      expect(resultado!.nombre, 'Pablo actualizado');
    });

    test('Debe eliminar un usuario', () async {
      await repositorio.guardarUsuario(usuario);
      await repositorio.eliminarUsuario('usuario1');

      final resultado = await repositorio.obtenerUsuario('usuario1');

      expect(resultado, isNull);
    });
  });
}
