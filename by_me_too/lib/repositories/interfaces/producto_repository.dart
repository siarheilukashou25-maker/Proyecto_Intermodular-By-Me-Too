
import '../../models/producto.dart';

abstract class ProductoRepository {
  Future<Producto?> obtenerProducto(String id);

  Future<List<Producto>> obtenerProductosGrupo(String grupoId);

  Future<void> crearProducto(Producto producto);

  Future<void> actualizarProducto(Producto producto);

  Future<void> eliminarProducto(String id);
}
