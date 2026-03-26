import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:safechild_ai/utils/constants.dart';

/// Widget pour afficher un graphique de temps d'écran par jour de la semaine
class ScreenTimeChart extends StatelessWidget {
  final List<double> screenTimes; // Temps en minutes pour chaque jour
  final double maxScreenTime;
  final List<String> days;

  const ScreenTimeChart({
    Key? key,
    required this.screenTimes,
    this.maxScreenTime = 480, // 8 heures
    this.days = const [
      'Lun',
      'Mar',
      'Mer',
      'Jeu',
      'Ven',
      'Sam',
      'Dim',
    ],
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.PADDING_MD),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppConstants.RADIUS_LG),
        boxShadow: const [AppConstants.SHADOW_MD],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Temps d\'écran par jour',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: AppConstants.PADDING_MD),
          SizedBox(
            height: 250,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: maxScreenTime,
                barTouchData: BarTouchData(
                  enabled: true,
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      return BarTooltipItem(
                        '${rod.toY.toInt()} min',
                        const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    },
                  ),
                ),
                titlesData: FlTitlesData(
                  show: true,
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index < 0 || index >= days.length) {
                          return const Text('');
                        }
                        return Text(
                          days[index],
                          style: const TextStyle(
                            color: AppConstants.NEUTRAL_GRAY,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        );
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      getTitlesWidget: (value, meta) {
                        if (value % 120 == 0) {
                          return Text(
                            '${value.toInt()}m',
                            style: const TextStyle(
                              color: AppConstants.NEUTRAL_GRAY,
                              fontSize: 10,
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                ),
                gridData: const FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 120,
                ),
                borderData: FlBorderData(
                  show: false,
                ),
                barGroups: List.generate(
                  screenTimes.length,
                  (index) {
                    final screenTime = screenTimes[index];
                    Color barColor = AppConstants.SUCCESS_GREEN;

                    if (screenTime > maxScreenTime * 0.8) {
                      barColor = AppConstants.ERROR_RED;
                    } else if (screenTime > maxScreenTime * 0.5) {
                      barColor = AppConstants.WARNING_YELLOW;
                    }

                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: screenTime,
                          color: barColor,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(AppConstants.RADIUS_SM),
                          ),
                          width: 16,
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: AppConstants.PADDING_MD),
          // Légende
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _LegendItem(
                color: AppConstants.SUCCESS_GREEN,
                label: '< 50% limite',
              ),
              _LegendItem(
                color: AppConstants.WARNING_YELLOW,
                label: '50-80% limite',
              ),
              _LegendItem(
                color: AppConstants.ERROR_RED,
                label: '> 80% limite',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppConstants.NEUTRAL_GRAY,
              ),
        ),
      ],
    );
  }
}
