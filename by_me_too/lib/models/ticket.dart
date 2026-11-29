
class Ticket {
  final String id;
  final String grupoId;
  final String compradorUid;
  final String tienda;
  final List<String> productosIds;
  final double total;
  final DateTime fechaCompra;
  final bool cerrado;

  Ticket({
    required this.id,
    required this.grupoId,
    required this.compradorUid,
    required this.tienda,
    required this.productosIds,
    required this.total,
    required this.fechaCompra,
    required this.cerrado,
  }) {
    if (id.trim().isEmpty) {
      throw ArgumentError('El ID del ticket no puede estar vacío');
    }

    if (grupoId.trim().isEmpty) {
      throw ArgumentError('El ID del grupo no puede estar vacío');
    }

    if (compradorUid.trim().isEmpty) {
      throw ArgumentError('El comprador no puede estar vacío');
    }

    if (tienda.trim().isEmpty) {
      throw ArgumentError('La tienda no puede estar vacía');
    }

    if (productosIds.isEmpty) {
      throw ArgumentError('El ticket debe contener productos');
    }

    if (total < 0) {
      throw ArgumentError('El total no puede ser negativo');
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'grupoId': grupoId,
      'compradorUid': compradorUid,
      'tienda': tienda,
      'productosIds': productosIds,
      'total': total,
      'fechaCompra': fechaCompra.toIso8601String(),
      'cerrado': cerrado,
    };
  }

  factory Ticket.fromJson(Map<String, dynamic> json) {
    return Ticket(
      id: json['id'] as String,
      grupoId: json['grupoId'] as String,
      compradorUid: json['compradorUid'] as String,
      tienda: json['tienda'] as String,
      productosIds: List<String>.from(json['productosIds'] as List),
      total: (json['total'] as num).toDouble(),
      fechaCompra: DateTime.parse(json['fechaCompra'] as String),
      cerrado: json['cerrado'] as bool,
    );
  }
}
