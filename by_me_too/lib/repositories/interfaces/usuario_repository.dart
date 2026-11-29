
import '../../models/usuario.dart';

abstract class UsuarioRepository {
  Future<Usuario?> obtenerUsuario(String uid);

  Future<void> guardarUsuario(Usuario usuario);

  Future<void> actualizarUsuario(Usuario usuario);

  Future<void> eliminarUsuario(String uid);
}
