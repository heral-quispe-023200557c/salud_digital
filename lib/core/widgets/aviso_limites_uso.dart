import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AvisoLimitesUso extends StatelessWidget {
  const AvisoLimitesUso({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label:
          'Aviso importante: Esta aplicación le recuerda lo que usted registró. No diagnostica, no prescribe ni modifica dosis médicas.',
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.fromLTRB(12, 8, 12, 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppTheme.ambarAvisoFondo,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFF59E0B), width: 1.5),
        ),
        child: const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.info_outline,
              color: AppTheme.ambarAvisoTexto,
              size: 24,
            ),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Esta app le recuerda lo que usted registró. No diagnostica, no prescribe ni modifica dosis. Siga siempre las indicaciones de su médico.',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.ambarAvisoTexto,
                  height: 1.35,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}