
class Usuario {
  final String uid;
  final String nombre;
  final String? email;
  final String? fotoUrl;
  final DateTime fechaRegistro;

  Usuario({
    required this.uid,
    required this.nombre,
    this.email,
    this.fotoUrl,
    required this.fechaRegistro,
  }) {
    if (uid.trim().isEmpty) {
      throw ArgumentError('El UID no puede estar vacío');
    }

    if (nombre.trim().isEmpty) {
      throw ArgumentError('El nombre no puede estar vacío');
    }

    if (email != null && email!.isNotEmpty && !email!.contains('@')) {
      throw ArgumentError('El email no es válido');
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'nombre': nombre,
      'email': email,
      'fotoUrl': fotoUrl,
      'fechaRegistro': fechaRegistro.toIso8601String(),
    };
  }

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      uid: json['uid'] as String,
      nombre: json['nombre'] as String,
      email: json['email'] as String?,
      fotoUrl: json['fotoUrl'] as String?,
      fechaRegistro: DateTime.parse(json['fechaRegistro'] as String),
    );
  }
}
