/// Estado visual de un componente de ByMeToo.
///
/// Lo decide quien usa el widget (normalmente el controller de la pantalla);
/// el widget solo lo pinta.
enum ByMeTooStatus {
  /// Funcionamiento normal: se puede pulsar.
  normal,

  /// No responde a toques ni teclado y se ve al ~38 % de opacidad.
  disabled,

  /// Algo ha fallado (p. ej. sin conexión). Se marca con el color de error y
  /// se anuncia al lector de pantalla.
  error,

  /// Hay una operación en curso. Se muestra un indicador de progreso.
  loading,
}
