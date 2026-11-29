
import 'package:material_ui/material_ui.dart';
import '../models/producto.dart';
import '../repositories/interfaces/producto_repository.dart';

class ProductoController extends ChangeNotifier {
  final ProductoRepository repositorio;

  List<Producto> productos = [];
  bool cargando = false;
  String? error;

  ProductoController({
    required this.repositorio,
  });

  Future<void> cargarProductosGrupo(String grupoId) async {
    cargando = true;
    error = null;
    notifyListeners();

    try {
      productos = await repositorio.obtenerProductosGrupo(grupoId);
    } catch (e) {
      error = 'Error al cargar los productos: $e';
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  Future<void> crearProducto(Producto producto) async {
    try {
      await repositorio.crearProducto(producto);
      productos.add(producto);
      error = null;
      notifyListeners();
    } catch (e) {
      error = 'Error al crear el producto: $e';
      notifyListeners();
    }
  }

  Future<void> actualizarProducto(Producto productoActualizado) async {
    try {
      await repositorio.actualizarProducto(productoActualizado);

      final indice = productos.indexWhere(
        (producto) => producto.id == productoActualizado.id,
      );

      if (indice != -1) {
        productos[indice] = productoActualizado;
      }

      error = null;
      notifyListeners();
    } catch (e) {
      error = 'Error al actualizar el producto: $e';
      notifyListeners();
    }
  }

  Future<void> eliminarProducto(String id) async {
    try {
      await repositorio.eliminarProducto(id);

      productos.removeWhere((producto) => producto.id == id);

      error = null;
      notifyListeners();
    } catch (e) {
      error = 'Error al eliminar el producto: $e';
      notifyListeners();
    }
  }
}
