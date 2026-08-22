import 'package:actividad_2/features/notas/models/grupo_notas.dart';
import 'package:actividad_2/features/notas/models/nota_resumen.dart';

const List<GrupoNotas> gruposDeEjemplo = [
  GrupoNotas(
    etiqueta: 'Hoy',
    notas: [
      NotaResumen(titulo: 'Cosas por hacer', fecha: 'Ahora'),
      NotaResumen(
        titulo: 'Contraseñas',
        fecha: 'Ahora',
        preview: 'Konami: n7jBit5PHMUi-nW',
      ),
    ],
  ),
  GrupoNotas(
    etiqueta: 'Últimos 30 días',
    notas: [NotaResumen(titulo: 'Tarea mañana', fecha: '08/10')],
  ),
  GrupoNotas(
    etiqueta: 'Mayo',
    notas: [NotaResumen(titulo: 'PROYECTO', fecha: '05/29')],
  ),
  GrupoNotas(
    etiqueta: 'Marzo',
    notas: [
      NotaResumen(titulo: 'Para hoy y mañana', fecha: '03/18'),
      NotaResumen(titulo: 'Mejoras urgentes', fecha: '03/18'),
      NotaResumen(titulo: 'Tareas y Actividades', fecha: '03/18'),
      NotaResumen(titulo: 'Bosquejo', fecha: '03/05', preview: 'tailwind'),
    ],
  ),
];
