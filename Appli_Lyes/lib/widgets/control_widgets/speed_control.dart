import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class SpeedControl extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const SpeedControl({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              'Contrôle de vitesse',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Slider(
              value: value,
              min: 0,
              max: 100,
              divisions: 10,
              label: value.round().toString(),
              onChanged: onChanged,
              activeColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
} 