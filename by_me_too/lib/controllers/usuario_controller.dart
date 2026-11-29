
import 'package:material_ui/material_ui.dart';
import '../models/usuario.dart';
import '../repositories/interfaces/usuario_repository.dart';

class UsuarioController extends ChangeNotifier {
  final UsuarioRepository repositorio;

  Usuario? usuario;
  bool cargando = false;
  String? error;

  UsuarioController({
    required this.repositorio,
  });

  Future<void> cargarUsuario(String uid) async {
    cargando = true;
    error = null;
    notifyListeners();

    try {
      usuario = await repositorio.obtenerUsuario(uid);
    } catch (e) {
      error = 'Error al cargar el usuario: $e';
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  Future<void> guardarUsuario(Usuario nuevoUsuario) async {
    try {
      await repositorio.guardarUsuario(nuevoUsuario);
      usuario = nuevoUsuario;
      error = null;
      notifyListeners();
    } catch (e) {
      error = 'Error al guardar el usuario: $e';
      notifyListeners();
    }
  }

  Future<void> actualizarUsuario(Usuario usuarioActualizado) async {
    try {
      await repositorio.actualizarUsuario(usuarioActualizado);
      usuario = usuarioActualizado;
      error = null;
      notifyListeners();
    } catch (e) {
      error = 'Error al actualizar el usuario: $e';
      notifyListeners();
    }
  }

  Future<void> eliminarUsuario(String uid) async {
    try {
      await repositorio.eliminarUsuario(uid);
      usuario = null;
      error = null;
      notifyListeners();
    } catch (e) {
      error = 'Error al eliminar el usuario: $e';
      notifyListeners();
    }
  }
}
