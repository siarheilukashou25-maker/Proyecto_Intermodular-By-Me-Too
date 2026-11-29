import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Forma de la barra inferior con una **elevación curva central hacia arriba**
/// (arco convexo) que abraza la mitad superior del botón `+`.
///
/// Es un [NotchedShape], así que se pasa a `BottomAppBar.shape` y Flutter le da
/// el rectángulo de la barra (`host`) y el del botón flotante ya ampliado con
/// el margen (`guest`). Si no hay botón, o no toca el borde superior, la barra
/// queda recta.
///
/// El arco es concéntrico con el botón, por eso el margen entre ambos es
/// uniforme. Los "hombros" ([shoulderRadius]) suavizan la unión con el borde
/// recto.
class ByMeTooConvexNotchedShape extends NotchedShape {
  /// Crea la forma. [shoulderRadius] controla lo suave que es la unión.
  const ByMeTooConvexNotchedShape({this.shoulderRadius = 10});

  /// Ancho horizontal de cada hombro.
  final double shoulderRadius;

  /// Ángulo (radianes) por debajo de la horizontal en el que el arco se une
  /// a los hombros. Un valor pequeño da una curva más redonda.
  static const double _joinAngle = 0.35;

  @override
  Path getOuterPath(Rect host, Rect? guest) {
    final Path path = topEdgePath(host, guest)
      ..lineTo(host.right, host.bottom)
      ..lineTo(host.left, host.bottom)
      ..close();
    return path;
  }

  /// Solo el borde superior (izquierda → derecha), para dibujar la línea de
  /// borde `#E2E8E5` siguiendo la curva.
  Path topEdgePath(Rect host, Rect? guest) {
    final Path path = Path()..moveTo(host.left, host.top);
    if (guest == null || !host.overlaps(guest) || guest.top >= host.top) {
      return path..lineTo(host.right, host.top);
    }

    final double radius = guest.width / 2;
    final Offset center = guest.center;
    final double top = host.top;

    // Puntos del círculo donde empieza y termina el arco (ligeramente por
    // encima del centro del botón, para que el hombro entre suave).
    const double startAngle = math.pi + _joinAngle;
    const double sweepAngle = math.pi - 2 * _joinAngle;
    final Offset arcStart = Offset(
      center.dx + radius * math.cos(startAngle),
      center.dy + radius * math.sin(startAngle),
    );
    final Offset arcEnd = Offset(
      center.dx - (arcStart.dx - center.dx),
      arcStart.dy,
    );

    // Si el arco queda por debajo del borde (botón casi fuera), recto.
    if (arcStart.dy >= top) {
      return path..lineTo(host.right, host.top);
    }

    final double s = shoulderRadius;
    final double leftFoot = center.dx - radius - s;
    final double rightFoot = center.dx + radius + s;
    // Tangente del círculo en arcStart: (sin δ, -cos δ).
    final Offset tangent = Offset(math.sin(_joinAngle), -math.cos(_joinAngle));
    final double k = s * 0.9;

    path
      ..lineTo(leftFoot, top)
      ..cubicTo(
        leftFoot + s * 0.8,
        top,
        arcStart.dx - tangent.dx * k,
        arcStart.dy - tangent.dy * k,
        arcStart.dx,
        arcStart.dy,
      )
      ..arcTo(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
      )
      ..cubicTo(
        arcEnd.dx + tangent.dx * k,
        arcEnd.dy - tangent.dy * k,
        rightFoot - s * 0.8,
        top,
        rightFoot,
        top,
      )
      ..lineTo(host.right, host.top);
    return path;
  }

  @override
  bool operator ==(Object other) =>
      other is ByMeTooConvexNotchedShape &&
      other.shoulderRadius == shoulderRadius;

  @override
  int get hashCode => shoulderRadius.hashCode;
}
