enum StatusPage {
  /// Estado inicial sin ejecutar acción
  initial,

  /// Cargando datos
  loading,

  /// Operación exitosa
  success,

  /// No hay datos (204 / lista vacía)
  empty,

  /// ❌ Error genérico
  error,

  /// 🌐 Sin conexión a internet / timeout
  noConnection,

  /// 🧠 Error del backend (4xx)
  backendError,

  /// 🔥 Error del servidor (5xx)
  serverError,

  /// 🔒 No autorizado / sesión expirada
  unauthorized,

  /// ❓ Error inesperado
  unknown,
}
