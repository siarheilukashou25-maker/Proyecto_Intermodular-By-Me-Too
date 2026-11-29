
import 'package:flutter_test/flutter_test.dart';
import 'package:by_me_too/models/grupo.dart';
import 'package:by_me_too/repositories/fakes/grupo_repository_fake.dart';

void main() {
  group('Pruebas de GrupoRepositoryFake', () {
    late GrupoRepositoryFake repositorio;
    late Grupo grupo;

    setUp(() {
      repositorio = GrupoRepositoryFake();

      grupo = Grupo(
        id: 'grupo1',
        nombre: 'Compra semanal',
        creadorUid: 'usuario1',
        miembros: ['usuario1', 'usuario2'],
        fechaCreacion: DateTime(2026, 11, 29),
      );
    });

    test('Debe crear y recuperar un grupo', () async {
      await repositorio.crearGrupo(grupo);

      final resultado = await repositorio.obtenerGrupo('grupo1');

      expect(resultado, isNotNull);
      expect(resultado!.nombre, 'Compra semanal');
    });

    test('Debe obtener los grupos de un usuario', () async {
      await repositorio.crearGrupo(grupo);

      final resultado = await repositorio.obtenerGruposUsuario('usuario2');

      expect(resultado.length, 1);
      expect(resultado.first.id, 'grupo1');
    });

    test('Debe actualizar un grupo', () async {
      await repositorio.crearGrupo(grupo);

      final actualizado = Grupo(
        id: 'grupo1',
        nombre: 'Compra mensual',
        creadorUid: 'usuario1',
        miembros: ['usuario1', 'usuario2'],
        fechaCreacion: DateTime(2026, 11, 29),
      );

      await repositorio.actualizarGrupo(actualizado);

      final resultado = await repositorio.obtenerGrupo('grupo1');

      expect(resultado!.nombre, 'Compra mensual');
    });

    test('Debe eliminar un grupo', () async {
      await repositorio.crearGrupo(grupo);
      await repositorio.eliminarGrupo('grupo1');

      final resultado = await repositorio.obtenerGrupo('grupo1');

      expect(resultado, isNull);
    });
  });
}
