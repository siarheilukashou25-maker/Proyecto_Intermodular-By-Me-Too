
import '../../models/grupo.dart';
import '../interfaces/grupo_repository.dart';

class GrupoRepositoryFake implements GrupoRepository {
  final Map<String, Grupo> _grupos = {};

  @override
  Future<Grupo?> obtenerGrupo(String id) async {
    return _grupos[id];
  }

  @override
  Future<List<Grupo>> obtenerGruposUsuario(String uid) async {
    return _grupos.values.where((grupo) {
      return grupo.miembros.contains(uid);
    }).toList();
  }

  @override
  Future<void> crearGrupo(Grupo grupo) async {
    _grupos[grupo.id] = grupo;
  }

  @override
  Future<void> actualizarGrupo(Grupo grupo) async {
    if (!_grupos.containsKey(grupo.id)) {
      throw Exception('El grupo no existe');
    }

    _grupos[grupo.id] = grupo;
  }

  @override
  Future<void> eliminarGrupo(String id) async {
    _grupos.remove(id);
  }
}
