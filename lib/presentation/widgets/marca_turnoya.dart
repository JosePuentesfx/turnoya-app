import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class MarcaTurnoYa extends StatelessWidget {
  const MarcaTurnoYa({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: AppTheme.primario,
            borderRadius: BorderRadius.circular(18),
          ),
          alignment: Alignment.center,
          child: const Text(
            'TY',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'TurnoYa',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        const Text(
          'Reserva tu cita sin esperar respuesta',
          style: TextStyle(color: Color(0xFF64748B)),
        ),
      ],
    );
  }
}
