import 'package:flutter/material.dart';

/// {@template bottom_loader}
/// Widget que muestra un indicador de carga circular
/// al final de una lista para indicar que se están cargando más elementos.
/// {@endtemplate}
class BottomLoader extends StatelessWidget {
  /// {@macro bottom_loader}
  const BottomLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: SizedBox(
          height: 24,
          width: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2,
          ),
        ),
      ),
    );
  }
}
