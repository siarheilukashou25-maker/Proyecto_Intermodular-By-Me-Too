
class Grupo {
  final String id;
  final String nombre;
  final String creadorUid;
  final List<String> miembros;
  final DateTime fechaCreacion;

  Grupo({
    required this.id,
    required this.nombre,
    required this.creadorUid,
    required this.miembros,
    required this.fechaCreacion,
  }) {
    if (id.trim().isEmpty) {
      throw ArgumentError('El ID del grupo no puede estar vacío');
    }

    if (nombre.trim().isEmpty) {
      throw ArgumentError('El nombre del grupo no puede estar vacío');
    }

    if (creadorUid.trim().isEmpty) {
      throw ArgumentError('El creador no puede estar vacío');
    }

    if (miembros.isEmpty) {
      throw ArgumentError('El grupo debe tener al menos un miembro');
    }

    if (!miembros.contains(creadorUid)) {
      throw ArgumentError('El creador debe pertenecer al grupo');
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'creadorUid': creadorUid,
      'miembros': miembros,
      'fechaCreacion': fechaCreacion.toIso8601String(),
    };
  }

  factory Grupo.fromJson(Map<String, dynamic> json) {
    return Grupo(
      id: json['id'] as String,
      nombre: json['nombre'] as String,
      creadorUid: json['creadorUid'] as String,
      miembros: List<String>.from(json['miembros'] as List),
      fechaCreacion: DateTime.parse(json['fechaCreacion'] as String),
    );
  }
}
