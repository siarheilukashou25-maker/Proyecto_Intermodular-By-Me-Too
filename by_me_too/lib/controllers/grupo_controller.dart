
import 'package:material_ui/material_ui.dart';
import '../models/grupo.dart';
import '../repositories/interfaces/grupo_repository.dart';

class GrupoController extends ChangeNotifier {
  final GrupoRepository repositorio;

  List<Grupo> grupos = [];
  bool cargando = false;
  String? error;

  GrupoController({
    required this.repositorio,
  });

  Future<void> cargarGruposUsuario(String uid) async {
    cargando = true;
    error = null;
    notifyListeners();

    try {
      grupos = await repositorio.obtenerGruposUsuario(uid);
    } catch (e) {
      error = 'Error al cargar los grupos: $e';
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  Future<void> crearGrupo(Grupo grupo) async {
    try {
      await repositorio.crearGrupo(grupo);
      grupos.add(grupo);
      error = null;
      notifyListeners();
    } catch (e) {
      error = 'Error al crear el grupo: $e';
      notifyListeners();
    }
  }

  Future<void> actualizarGrupo(Grupo grupoActualizado) async {
    try {
      await repositorio.actualizarGrupo(grupoActualizado);

      final indice = grupos.indexWhere(
        (grupo) => grupo.id == grupoActualizado.id,
      );

      if (indice != -1) {
        grupos[indice] = grupoActualizado;
      }

      error = null;
      notifyListeners();
    } catch (e) {
      error = 'Error al actualizar el grupo: $e';
      notifyListeners();
    }
  }

  Future<void> eliminarGrupo(String id) async {
    try {
      await repositorio.eliminarGrupo(id);

      grupos.removeWhere((grupo) => grupo.id == id);

      error = null;
      notifyListeners();
    } catch (e) {
      error = 'Error al eliminar el grupo: $e';
      notifyListeners();
    }
  }

  Future<void> crearGrupoNuevo(String nombre, String uid) async {
    if (nombre.trim().isEmpty) {
      error = 'El nombre del grupo no puede estar vacío';
      notifyListeners();
      return;
    }

    final grupo = Grupo(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      nombre: nombre.trim(),
      creadorUid: uid,
      miembros: [uid],
      fechaCreacion: DateTime.now(),
    );

    await crearGrupo(grupo);
  }

}
