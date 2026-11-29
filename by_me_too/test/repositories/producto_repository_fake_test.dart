
import 'package:flutter_test/flutter_test.dart';
import 'package:by_me_too/models/producto.dart';
import 'package:by_me_too/repositories/fakes/producto_repository_fake.dart';

void main() {
  group('Pruebas de ProductoRepositoryFake', () {
    late ProductoRepositoryFake repositorio;
    late Producto producto;

    setUp(() {
      repositorio = ProductoRepositoryFake();

      producto = Producto(
        id: 'producto1',
        nombre: 'Leche',
        precio: 1.20,
        cantidad: 2,
        grupoId: 'grupo1',
        creadorUid: 'usuario1',
        compartido: true,
      );
    });

    test('Debe crear y recuperar un producto', () async {
      await repositorio.crearProducto(producto);

      final resultado = await repositorio.obtenerProducto('producto1');

      expect(resultado, isNotNull);
      expect(resultado!.nombre, 'Leche');
    });

    test('Debe obtener los productos de un grupo', () async {
      await repositorio.crearProducto(producto);

      final resultado = await repositorio.obtenerProductosGrupo('grupo1');

      expect(resultado.length, 1);
      expect(resultado.first.id, 'producto1');
    });

    test('Debe actualizar un producto', () async {
      await repositorio.crearProducto(producto);

      final actualizado = Producto(
        id: 'producto1',
        nombre: 'Leche entera',
        precio: 1.50,
        cantidad: 2,
        grupoId: 'grupo1',
        creadorUid: 'usuario1',
        compartido: true,
      );

      await repositorio.actualizarProducto(actualizado);

      final resultado = await repositorio.obtenerProducto('producto1');

      expect(resultado!.nombre, 'Leche entera');
      expect(resultado.precio, 1.50);
    });

    test('Debe eliminar un producto', () async {
      await repositorio.crearProducto(producto);
      await repositorio.eliminarProducto('producto1');

      final resultado = await repositorio.obtenerProducto('producto1');

      expect(resultado, isNull);
    });
  });
}
