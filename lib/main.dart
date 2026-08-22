import 'package:flutter/material.dart';
import 'package:actividad_2/core/theme.dart';
import 'package:actividad_2/features/notas/notas_screen.dart';

void main() => runApp(const NotasCloneApp());

class NotasCloneApp extends StatelessWidget {
  const NotasCloneApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Notas — Clon',
    theme: appTheme,
    home: const NotasScreen(),
  );
}
