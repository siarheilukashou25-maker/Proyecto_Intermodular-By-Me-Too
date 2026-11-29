
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/usuario.dart';
import '../interfaces/usuario_repository.dart';

class UsuarioRepositoryFirebase implements UsuarioRepository {
  final FirebaseFirestore firestore;

  UsuarioRepositoryFirebase({
    FirebaseFirestore? firestore,
  }) : firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get usuarios =>
      firestore.collection('usuarios');

  @override
  Future<Usuario?> obtenerUsuario(String uid) async {
    final documento = await usuarios.doc(uid).get();

    if (!documento.exists) {
      return null;
    }

    return Usuario.fromJson(documento.data()!);
  }

  @override
  Future<void> guardarUsuario(Usuario usuario) async {
    await usuarios.doc(usuario.uid).set(usuario.toJson());
  }

  @override
  Future<void> actualizarUsuario(Usuario usuario) async {
    await usuarios.doc(usuario.uid).update(usuario.toJson());
  }

  @override
  Future<void> eliminarUsuario(String uid) async {
    await usuarios.doc(uid).delete();
  }
}
