import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/subject_provider.dart';
import '../widgets/grade_chip.dart';


class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final provider = context.watch<SubjectProvider>();
    final hasSubjects = provider.totalSubjects > 0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Icon(Icons.bar_chart_rounded, size: 64, color: colorScheme.primary),
          const SizedBox(height: 16),
          Text(
            'Result Summary',
            style: textTheme.headlineSmall?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 24),
          _SummaryCard(
            icon: Icons.numbers,
            label: 'Total subjects',
            valueText: '${provider.totalSubjects}',
          ),
          const SizedBox(height: 12),
          _SummaryCard(
            icon: Icons.trending_up,
            label: 'Average mark',
            valueText:
                hasSubjects ? provider.averageMark.toStringAsFixed(1) : '-',
          ),
          const SizedBox(height: 12),
          _SummaryCard(
            icon: Icons.workspace_premium_outlined,
            label: 'Overall grade',
            trailing: hasSubjects
                ? GradeChip(grade: provider.overallGrade)
                : Text('-', style: textTheme.titleLarge),
          ),
          const SizedBox(height: 12),
          _SummaryCard(
            icon: Icons.check_circle_outline,
            label: 'Passing subjects',
            valueText: '${provider.passingSubjects.length} / ${provider.totalSubjects}',
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? valueText;
  final Widget? trailing;

  const _SummaryCard({
    required this.icon,
    required this.label,
    this.valueText,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        leading: Icon(icon, color: colorScheme.primary),
        title: Text(
          label,
          style: textTheme.bodyLarge?.copyWith(color: colorScheme.onSurface),
        ),
        trailing: trailing ??
            Text(
              valueText ?? '-',
              style: textTheme.titleLarge?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.bold,
              ),
            ),
      ),
    );
  }
}
