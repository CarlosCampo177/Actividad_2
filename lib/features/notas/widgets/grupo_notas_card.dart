import 'package:flutter/material.dart';
import 'package:actividad_2/features/notas/models/grupo_notas.dart';
import 'package:actividad_2/features/notas/widgets/nota_row.dart';

class GrupoNotasCard extends StatelessWidget {
  const GrupoNotasCard({super.key, required this.grupo});

  final GrupoNotas grupo;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(grupo.etiqueta, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                for (var i = 0; i < grupo.notas.length; i++) ...[
                  NotaRow(nota: grupo.notas[i]),
                  if (i != grupo.notas.length - 1) const Divider(height: 1),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
