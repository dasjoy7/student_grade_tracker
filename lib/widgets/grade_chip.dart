import 'package:flutter/material.dart';

class GradeChip extends StatelessWidget {
  final String grade;

  const GradeChip({super.key, required this.grade});

  Color _backgroundColor(ColorScheme scheme) {
    switch (grade) {
      case 'A':
        return scheme.primary;
      case 'B':
        return scheme.secondary;
      case 'C':
        return scheme.tertiary;
      default:
        return scheme.error;
    }
  }

  Color _foregroundColor(ColorScheme scheme) {
    switch (grade) {
      case 'A':
        return scheme.onPrimary;
      case 'B':
        return scheme.onSecondary;
      case 'C':
        return scheme.onTertiary;
      default:
        return scheme.onError;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: _backgroundColor(scheme),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        grade,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: _foregroundColor(scheme),
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}
