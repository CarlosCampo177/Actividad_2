/// Una fila dentro de un grupo: título, fecha, y opcionalmente un adelanto
/// del contenido.
class NotaResumen {
  const NotaResumen({required this.titulo, required this.fecha, this.preview});

  final String titulo;
  final String fecha; // ya viene formateada, ej. "07/30"
  final String? preview;
}
