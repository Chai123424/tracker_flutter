import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:tracker_flutter/providers/dashboard_provider.dart';

class ExpensePieChart extends ConsumerWidget {
  const ExpensePieChart({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expenseBreakdownAsync = ref.watch(expenseBreakdownProvider);

    return expenseBreakdownAsync.when(
      data: (breakdown) {
        if (breakdown.isEmpty) {
          return const Center(child: Text('Aucune donnée de répartition.'));
        }

        final totalExpenses = breakdown.values.fold(0.0, (sum, cost) => sum + cost);
        if (totalExpenses == 0) {
          return const Center(child: Text('Total des dépenses est de 0.'));
        }

        final List<PieChartSectionData> sections = [];
        int i = 0;
        final colors = [
          Colors.blue,
          Colors.orange,
          Colors.green,
          Colors.red,
          Colors.purple,
          Colors.yellow,
        ];

        breakdown.forEach((category, cost) {
          final isGasoline = category == 'Gasoil';
          final percentage = (cost / totalExpenses) * 100;
          sections.add(
            PieChartSectionData(
              color: isGasoline ? Colors.blue : colors[i % colors.length],
              value: cost,
              title: '${percentage.toStringAsFixed(1)}%',
              radius: 50,
              titleStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          );
          i++;
        });

        return Column(
          children: [
            Expanded(
              child: PieChart(
                PieChartData(
                  sections: sections,
                  centerSpaceRadius: 40,
                  sectionsSpace: 2,
                  startDegreeOffset: -90,
                  borderData: FlBorderData(show: false),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              children: breakdown.entries.map((entry) {
                final isGasoline = entry.key == 'Gasoil';
                final color = isGasoline ? Colors.blue : colors[breakdown.keys.toList().indexOf(entry.key) % colors.length];
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      color: color,
                    ),
                    const SizedBox(width: 4),
                    Text(entry.key),
                  ],
                );
              }).toList(),
            ),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => Center(child: Text('Erreur: $e')),
    );
  }
}
