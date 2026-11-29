
import 'package:flutter_test/flutter_test.dart';
import 'package:by_me_too/controllers/producto_controller.dart';
import 'package:by_me_too/models/producto.dart';
import 'package:by_me_too/repositories/fakes/producto_repository_fake.dart';

void main() {
  late ProductoRepositoryFake repositorio;
  late ProductoController controller;

  final productoPrueba = Producto(
    id: 'producto1',
    nombre: 'Leche',
    precio: 1.50,
    cantidad: 2,
    grupoId: 'grupo1',
    creadorUid: 'usuario1',
    compartido: true,
  );

  setUp(() {
    repositorio = ProductoRepositoryFake();
    controller = ProductoController(repositorio: repositorio);
  });

  tearDown(() {
    controller.dispose();
  });

  test('Carga los productos de un grupo', () async {
    await repositorio.crearProducto(productoPrueba);

    await controller.cargarProductosGrupo('grupo1');

    expect(controller.productos.length, 1);
    expect(controller.productos.first.nombre, 'Leche');
    expect(controller.cargando, false);
    expect(controller.error, null);
  });

  test('Crea un producto correctamente', () async {
    await controller.crearProducto(productoPrueba);

    final producto = await repositorio.obtenerProducto('producto1');

    expect(producto?.nombre, 'Leche');
    expect(controller.productos.length, 1);
  });

  test('Actualiza un producto correctamente', () async {
    await repositorio.crearProducto(productoPrueba);
    controller.productos.add(productoPrueba);

    final productoActualizado = Producto(
      id: 'producto1',
      nombre: 'Leche entera',
      precio: 1.70,
      cantidad: 2,
      grupoId: 'grupo1',
      creadorUid: 'usuario1',
      compartido: true,
    );

    await controller.actualizarProducto(productoActualizado);

    expect(controller.productos.first.nombre, 'Leche entera');
    expect(controller.productos.first.precio, 1.70);
  });

  test('Elimina un producto correctamente', () async {
    await repositorio.crearProducto(productoPrueba);
    controller.productos.add(productoPrueba);

    await controller.eliminarProducto('producto1');

    expect(controller.productos, isEmpty);
    expect(await repositorio.obtenerProducto('producto1'), null);
  });

  test('Notifica los cambios a los widgets', () async {
    int notificaciones = 0;

    controller.addListener(() {
      notificaciones++;
    });

    await controller.crearProducto(productoPrueba);

    expect(notificaciones, 1);
  });
}
