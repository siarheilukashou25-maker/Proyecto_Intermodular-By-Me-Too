
import '../../models/grupo.dart';

abstract class GrupoRepository {
  Future<Grupo?> obtenerGrupo(String id);

  Future<List<Grupo>> obtenerGruposUsuario(String uid);

  Future<void> crearGrupo(Grupo grupo);

  Future<void> actualizarGrupo(Grupo grupo);

  Future<void> eliminarGrupo(String id);
}
