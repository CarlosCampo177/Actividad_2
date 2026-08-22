import 'package:actividad_2/features/notas/models/nota_resumen.dart';

/// Un grupo de notas bajo un mismo encabezado temporal ("Mayo", "Marzo"...).
class GrupoNotas {
  const GrupoNotas({required this.etiqueta, required this.notas});

  final String etiqueta;
  final List<NotaResumen> notas;
}
