
import '../../models/producto.dart';
import '../interfaces/producto_repository.dart';

class ProductoRepositoryFake implements ProductoRepository {
  final Map<String, Producto> _productos = {};

  @override
  Future<Producto?> obtenerProducto(String id) async {
    return _productos[id];
  }

  @override
  Future<List<Producto>> obtenerProductosGrupo(String grupoId) async {
    return _productos.values.where((producto) {
      return producto.grupoId == grupoId;
    }).toList();
  }

  @override
  Future<void> crearProducto(Producto producto) async {
    _productos[producto.id] = producto;
  }

  @override
  Future<void> actualizarProducto(Producto producto) async {
    if (!_productos.containsKey(producto.id)) {
      throw Exception('El producto no existe');
    }

    _productos[producto.id] = producto;
  }

  @override
  Future<void> eliminarProducto(String id) async {
    _productos.remove(id);
  }
}
