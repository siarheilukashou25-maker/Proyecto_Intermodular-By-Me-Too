
import 'package:flutter_test/flutter_test.dart';
import 'package:by_me_too/models/usuario.dart';

void main() {
  group('Pruebas del modelo Usuario', () {
    final usuario = Usuario(
      uid: 'usuario1',
      nombre: 'Pablo',
      email: 'pablo@email.com',
      fechaRegistro: DateTime(2026, 11, 29),
    );

    test('Debe crear un usuario correctamente', () {
      expect(usuario.uid, 'usuario1');
      expect(usuario.nombre, 'Pablo');
      expect(usuario.email, 'pablo@email.com');
    });

    test('Debe convertir un usuario a JSON', () {
      final json = usuario.toJson();

      expect(json['uid'], 'usuario1');
      expect(json['nombre'], 'Pablo');
      expect(json['email'], 'pablo@email.com');
    });

    test('Debe recuperar un usuario desde JSON', () {
      final json = usuario.toJson();
      final usuarioRecuperado = Usuario.fromJson(json);

      expect(usuarioRecuperado.uid, usuario.uid);
      expect(usuarioRecuperado.nombre, usuario.nombre);
      expect(usuarioRecuperado.email, usuario.email);
    });

    test('No debe permitir un UID vacío', () {
      expect(
        () => Usuario(
          uid: '',
          nombre: 'Pablo',
          fechaRegistro: DateTime.now(),
        ),
        throwsArgumentError,
      );
    });

    test('No debe permitir un nombre vacío', () {
      expect(
        () => Usuario(
          uid: 'usuario1',
          nombre: '',
          fechaRegistro: DateTime.now(),
        ),
        throwsArgumentError,
      );
    });
  });
}
