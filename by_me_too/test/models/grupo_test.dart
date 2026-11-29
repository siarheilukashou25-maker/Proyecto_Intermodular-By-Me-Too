
import 'package:flutter_test/flutter_test.dart';
import 'package:by_me_too/models/grupo.dart';

void main() {
  group('Pruebas del modelo Grupo', () {
    final grupo = Grupo(
      id: 'grupo1',
      nombre: 'Compra semanal',
      creadorUid: 'usuario1',
      miembros: ['usuario1', 'usuario2'],
      fechaCreacion: DateTime(2026, 11, 29),
    );

    test('Debe crear un grupo correctamente', () {
      expect(grupo.id, 'grupo1');
      expect(grupo.nombre, 'Compra semanal');
      expect(grupo.miembros.length, 2);
    });

    test('Debe convertir un grupo a JSON', () {
      final json = grupo.toJson();

      expect(json['id'], 'grupo1');
      expect(json['nombre'], 'Compra semanal');
      expect(json['creadorUid'], 'usuario1');
    });

    test('Debe recuperar un grupo desde JSON', () {
      final json = grupo.toJson();
      final grupoRecuperado = Grupo.fromJson(json);

      expect(grupoRecuperado.id, grupo.id);
      expect(grupoRecuperado.nombre, grupo.nombre);
      expect(grupoRecuperado.miembros, grupo.miembros);
    });

    test('No debe permitir un nombre vacío', () {
      expect(
        () => Grupo(
          id: 'grupo1',
          nombre: '',
          creadorUid: 'usuario1',
          miembros: ['usuario1'],
          fechaCreacion: DateTime.now(),
        ),
        throwsArgumentError,
      );
    });

    test('El creador debe pertenecer al grupo', () {
      expect(
        () => Grupo(
          id: 'grupo1',
          nombre: 'Compra semanal',
          creadorUid: 'usuario1',
          miembros: ['usuario2'],
          fechaCreacion: DateTime.now(),
        ),
        throwsArgumentError,
      );
    });
  });
}
