import 'package:flutter/material.dart';

class NotasTopBar extends StatelessWidget {
  const NotasTopBar({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(16),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const _BotonCircular(icono: Icons.view_sidebar_outlined),
        const _SegmentoNotasTareas(),
        const _BotonCircular(icono: Icons.list_alt),
      ],
    ),
  );
}

class _BotonCircular extends StatelessWidget {
  const _BotonCircular({required this.icono});

  final IconData icono;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CircleAvatar(
      backgroundColor: theme.colorScheme.surfaceContainerHighest,
      child: Icon(icono, color: theme.colorScheme.onSurface),
    );
  }
}

class _SegmentoNotasTareas extends StatefulWidget {
  const _SegmentoNotasTareas();

  @override
  State<_SegmentoNotasTareas> createState() => _SegmentoNotasTareasState();
}

class _SegmentoNotasTareasState extends State<_SegmentoNotasTareas> {
  int _seleccionado = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Opcion(
            'Notas',
            0,
            _seleccionado,
            (i) => setState(() => _seleccionado = i),
          ),
          _Opcion(
            'Tareas',
            1,
            _seleccionado,
            (i) => setState(() => _seleccionado = i),
          ),
        ],
      ),
    );
  }
}

class _Opcion extends StatelessWidget {
  const _Opcion(this.texto, this.indice, this.seleccionado, this.onTap);

  final String texto;
  final int indice;
  final int seleccionado;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activo = indice == seleccionado;
    return GestureDetector(
      onTap: () => onTap(indice),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: activo ? theme.colorScheme.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          texto,
          style: theme.textTheme.labelLarge?.copyWith(
            color: activo
                ? theme.colorScheme.onSurface
                : theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
