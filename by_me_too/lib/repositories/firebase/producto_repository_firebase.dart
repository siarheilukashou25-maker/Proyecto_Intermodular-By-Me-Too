
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/producto.dart';
import '../interfaces/producto_repository.dart';

class ProductoRepositoryFirebase implements ProductoRepository {
  final FirebaseFirestore firestore;

  ProductoRepositoryFirebase({
    FirebaseFirestore? firestore,
  }) : firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get productos =>
      firestore.collection('productos');

  @override
  Future<Producto?> obtenerProducto(String id) async {
    final documento = await productos.doc(id).get();

    if (!documento.exists) {
      return null;
    }

    return Producto.fromJson(documento.data()!);
  }

  @override
  Future<List<Producto>> obtenerProductosGrupo(String grupoId) async {
    final consulta = await productos
        .where('grupoId', isEqualTo: grupoId)
        .get();

    return consulta.docs.map((documento) {
      return Producto.fromJson(documento.data());
    }).toList();
  }

  @override
  Future<void> crearProducto(Producto producto) async {
    await productos.doc(producto.id).set(producto.toJson());
  }

  @override
  Future<void> actualizarProducto(Producto producto) async {
    await productos.doc(producto.id).update(producto.toJson());
  }

  @override
  Future<void> eliminarProducto(String id) async {
    await productos.doc(id).delete();
  }
}
