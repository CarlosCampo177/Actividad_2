import 'package:flutter/material.dart';
import 'package:actividad_2/features/notas/models/nota_resumen.dart';

class NotaRow extends StatelessWidget {
  const NotaRow({super.key, required this.nota});

  final NotaResumen nota;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(nota.titulo, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 4),
          Row(
            children: [
              _Chip(texto: nota.fecha),
              if (nota.preview != null) ...[
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    nota.preview!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.texto});

  final String texto;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(texto, style: theme.textTheme.labelSmall),
    );
  }
}
