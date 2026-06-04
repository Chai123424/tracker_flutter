import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:tracker_flutter/providers/dashboard_provider.dart';

class MonthlyBarChart extends ConsumerWidget {
  const MonthlyBarChart({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final monthlyExpensesAsync = ref.watch(monthlyExpensesProvider);

    return monthlyExpensesAsync.when(
      data: (expenses) {
        if (expenses.isEmpty) {
          return const Center(child: Text('Aucune dépense mensuelle enregistrée.'));
        }

        final sortedMonths = expenses.keys.toList()
          ..sort((a, b) => a.compareTo(b));

        double maxY = 0;
        final barGroups = sortedMonths.asMap().entries.map((entry) {
          final index = entry.key;
          final monthYear = entry.value;
          final cost = expenses[monthYear] ?? 0;

          if (cost > maxY) {
            maxY = cost;
          }

          return BarChartGroupData(
            x: index,
            barRods: [
              BarChartRodData(
                toY: cost,
                color: Colors.blue,
                width: 16,
                borderRadius: BorderRadius.circular(4),
              ),
            ],
          );
        }).toList();

        return BarChart(
          BarChartData(
            barGroups: barGroups,
            titlesData: FlTitlesData(
              show: true,
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    final monthYear = sortedMonths[value.toInt()];
                    final date = DateTime.parse('${monthYear}-01');
                    return Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        DateFormat.MMM('fr').format(date),
                        style: const TextStyle(fontSize: 10),
                      ),
                    );
                  },
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  interval: maxY / 4,
                  getTitlesWidget: (value, meta) {
                    return Text(
                      '${value.toInt()} DH',
                      style: const TextStyle(fontSize: 10),
                    );
                  },
                  reservedSize: 40,
                ),
              ),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            gridData: FlGridData(
              show: true,
              drawHorizontalLine: true,
              getDrawingHorizontalLine: (value) => FlLine(
                color: Colors.grey.withOpacity(0.2),
                strokeWidth: 1,
              ),
              drawVerticalLine: false,
            ),
            borderData: FlBorderData(
              show: true,
              border: Border.all(color: Colors.grey.withOpacity(0.2), width: 1),
            ),
            alignment: BarChartAlignment.spaceAround,
            maxY: maxY * 1.2, // Add some padding to the top
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => Center(child: Text('Erreur: $e')),
    );
  }
}
