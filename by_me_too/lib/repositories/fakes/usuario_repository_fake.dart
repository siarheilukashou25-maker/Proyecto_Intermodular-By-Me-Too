
import '../../models/usuario.dart';
import '../interfaces/usuario_repository.dart';

class UsuarioRepositoryFake implements UsuarioRepository {
  final Map<String, Usuario> _usuarios = {};

  @override
  Future<Usuario?> obtenerUsuario(String uid) async {
    return _usuarios[uid];
  }

  @override
  Future<void> guardarUsuario(Usuario usuario) async {
    _usuarios[usuario.uid] = usuario;
  }

  @override
  Future<void> actualizarUsuario(Usuario usuario) async {
    if (!_usuarios.containsKey(usuario.uid)) {
      throw Exception('El usuario no existe');
    }

    _usuarios[usuario.uid] = usuario;
  }

  @override
  Future<void> eliminarUsuario(String uid) async {
    _usuarios.remove(uid);
  }
}
