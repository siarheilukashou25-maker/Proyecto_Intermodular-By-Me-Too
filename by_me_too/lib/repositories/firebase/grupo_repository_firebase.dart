
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/grupo.dart';
import '../interfaces/grupo_repository.dart';

class GrupoRepositoryFirebase implements GrupoRepository {
  final FirebaseFirestore firestore;

  GrupoRepositoryFirebase({
    FirebaseFirestore? firestore,
  }) : firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get grupos =>
      firestore.collection('grupos');

  @override
  Future<Grupo?> obtenerGrupo(String id) async {
    final documento = await grupos.doc(id).get();

    if (!documento.exists) {
      return null;
    }

    return Grupo.fromJson(documento.data()!);
  }

  @override
  Future<List<Grupo>> obtenerGruposUsuario(String uid) async {
    final consulta = await grupos
        .where('miembros', arrayContains: uid)
        .get();

    return consulta.docs.map((documento) {
      return Grupo.fromJson(documento.data());
    }).toList();
  }

  @override
  Future<void> crearGrupo(Grupo grupo) async {
    await grupos.doc(grupo.id).set(grupo.toJson());
  }

  @override
  Future<void> actualizarGrupo(Grupo grupo) async {
    await grupos.doc(grupo.id).update(grupo.toJson());
  }

  @override
  Future<void> eliminarGrupo(String id) async {
    await grupos.doc(id).delete();
  }
}
