
class Producto {
  final String id;
  final String nombre;
  final double precio;
  final int cantidad;
  final String grupoId;
  final String creadorUid;
  final bool compartido;

  Producto({
    required this.id,
    required this.nombre,
    required this.precio,
    required this.cantidad,
    required this.grupoId,
    required this.creadorUid,
    required this.compartido,
  }) {
    if (id.trim().isEmpty) {
      throw ArgumentError('El ID del producto no puede estar vacío');
    }

    if (nombre.trim().isEmpty) {
      throw ArgumentError('El nombre del producto no puede estar vacío');
    }

    if (precio < 0) {
      throw ArgumentError('El precio no puede ser negativo');
    }

    if (cantidad <= 0) {
      throw ArgumentError('La cantidad debe ser mayor que cero');
    }

    if (grupoId.trim().isEmpty) {
      throw ArgumentError('El ID del grupo no puede estar vacío');
    }

    if (creadorUid.trim().isEmpty) {
      throw ArgumentError('El creador no puede estar vacío');
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'precio': precio,
      'cantidad': cantidad,
      'grupoId': grupoId,
      'creadorUid': creadorUid,
      'compartido': compartido,
    };
  }

  factory Producto.fromJson(Map<String, dynamic> json) {
    return Producto(
      id: json['id'] as String,
      nombre: json['nombre'] as String,
      precio: (json['precio'] as num).toDouble(),
      cantidad: json['cantidad'] as int,
      grupoId: json['grupoId'] as String,
      creadorUid: json['creadorUid'] as String,
      compartido: json['compartido'] as bool,
    );
  }
}
