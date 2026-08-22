import 'package:flutter/material.dart';
import 'package:actividad_2/features/notas/data/notas_mock.dart';
import 'package:actividad_2/features/notas/widgets/busqueda_flotante.dart';
import 'package:actividad_2/features/notas/widgets/grupo_notas_card.dart';
import 'package:actividad_2/features/notas/widgets/notas_top_bar.dart';

class NotasScreen extends StatelessWidget {
  const NotasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const NotasTopBar(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Sin categoría',
                    style: theme.textTheme.headlineMedium,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                    itemCount: gruposDeEjemplo.length,
                    itemBuilder: (context, i) =>
                        GrupoNotasCard(grupo: gruposDeEjemplo[i]),
                  ),
                ),
              ],
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: const BusquedaFlotante(),
            ),
          ],
        ),
      ),
    );
  }
}
