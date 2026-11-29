
import 'package:flutter_test/flutter_test.dart';
import 'package:by_me_too/models/producto.dart';

void main() {
  group('Pruebas del modelo Producto', () {
    final producto = Producto(
      id: 'producto1',
      nombre: 'Leche',
      precio: 1.20,
      cantidad: 2,
      grupoId: 'grupo1',
      creadorUid: 'usuario1',
      compartido: true,
    );

    test('Debe crear un producto correctamente', () {
      expect(producto.id, 'producto1');
      expect(producto.nombre, 'Leche');
      expect(producto.precio, 1.20);
      expect(producto.cantidad, 2);
    });

    test('Debe convertir un producto a JSON', () {
      final json = producto.toJson();

      expect(json['nombre'], 'Leche');
      expect(json['precio'], 1.20);
      expect(json['compartido'], true);
    });

    test('Debe recuperar un producto desde JSON', () {
      final json = producto.toJson();
      final productoRecuperado = Producto.fromJson(json);

      expect(productoRecuperado.id, producto.id);
      expect(productoRecuperado.nombre, producto.nombre);
      expect(productoRecuperado.precio, producto.precio);
      expect(productoRecuperado.compartido, producto.compartido);
    });

    test('No debe permitir un precio negativo', () {
      expect(
        () => Producto(
          id: 'producto1',
          nombre: 'Leche',
          precio: -1,
          cantidad: 1,
          grupoId: 'grupo1',
          creadorUid: 'usuario1',
          compartido: true,
        ),
        throwsArgumentError,
      );
    });

    test('No debe permitir una cantidad igual a cero', () {
      expect(
        () => Producto(
          id: 'producto1',
          nombre: 'Leche',
          precio: 1,
          cantidad: 0,
          grupoId: 'grupo1',
          creadorUid: 'usuario1',
          compartido: true,
        ),
        throwsArgumentError,
      );
    });
  });
}
