import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:safechild_ai/utils/constants.dart';
import 'package:safechild_ai/utils/helpers.dart';

/// Modèle pour les données du graphique camembert
class PieChartData {
  final String category;
  final double percentage;
  final Color color;

  PieChartData({
    required this.category,
    required this.percentage,
    required this.color,
  });
}

/// Widget pour afficher un graphique camembert des catégories
class CategoryPieChart extends StatefulWidget {
  final List<PieChartData> data;
  final String title;

  const CategoryPieChart({
    Key? key,
    required this.data,
    this.title = 'Répartition par catégorie',
  }) : super(key: key);

  @override
  State<CategoryPieChart> createState() => _CategoryPieChartState();
}

class _CategoryPieChartState extends State<CategoryPieChart> {
  int touchedIndex = -1;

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
            widget.title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: AppConstants.PADDING_MD),
          SizedBox(
            height: 250,
            child: widget.data.isEmpty
                ? Center(
                    child: Text(
                      'Aucune donnée',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  )
                : PieChart(
                    PieChartData(
                      pieTouchData: PieTouchData(
                        touchCallback: (FlTouchEvent event, pieTouchResponse) {
                          setState(() {
                            if (!event.isInterestedForInteraction ||
                                pieTouchResponse == null) {
                              touchedIndex = -1;
                            } else {
                              touchedIndex = pieTouchResponse
                                  .touchedSection?.touchedSectionIndex ??
                                  -1;
                            }
                          });
                        },
                      ),
                      sections: List.generate(
                        widget.data.length,
                        (index) {
                          final data = widget.data[index];
                          final isTouched = index == touchedIndex;
                          final fontSize = isTouched ? 16.0 : 12.0;
                          final radius = isTouched ? 110.0 : 100.0;

                          return PieChartSectionData(
                            color: data.color,
                            value: data.percentage,
                            title: '${data.percentage.toStringAsFixed(1)}%',
                            radius: radius,
                            titleStyle: TextStyle(
                              fontSize: fontSize,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          );
                        },
                      ),
                      centerSpaceRadius: 0,
                      sectionsSpace: 2,
                    ),
                  ),
          ),
          const SizedBox(height: AppConstants.PADDING_MD),
          // Légende
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(
                widget.data.length,
                (index) {
                  final item = widget.data[index];
                  return Padding(
                    padding: const EdgeInsets.only(
                      right: AppConstants.PADDING_MD,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: item.color,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${item.category} (${item.percentage.toStringAsFixed(1)}%)',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                color: AppConstants.NEUTRAL_GRAY,
                              ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Helper pour créer des données de graphique camembert
class PieChartHelper {
  /// Génère une liste de couleurs pour les catégories
  static List<Color> generateColors(int count) {
    const colors = [
      AppConstants.PRIMARY_BLUE,
      AppConstants.SECONDARY_GREEN,
      AppConstants.ACCENT_ORANGE,
      AppConstants.SUCCESS_GREEN,
      AppConstants.WARNING_YELLOW,
      AppConstants.ERROR_RED,
      AppConstants.INFO_BLUE,
      Color(0xFF9C27B0), // Purple
      Color(0xFF00BCD4), // Cyan
      Color(0xFFFF9800), // Deep Orange
    ];

    return List.generate(
      count,
      (index) => colors[index % colors.length],
    );
  }

  /// Crée des données de graphique à partir d'une map
  static List<PieChartData> fromMap(
    Map<String, double> data, [
    List<Color>? customColors,
  ]) {
    final colors = customColors ?? generateColors(data.length);

    return List.generate(
      data.length,
      (index) {
        final entry = data.entries.elementAt(index);
        return PieChartData(
          category: entry.key,
          percentage: entry.value,
          color: colors[index],
        );
      },
    );
  }

  /// Crée des données de graphique à partir d'une liste de tuples
  static List<PieChartData> fromList(
    List<(String, double)> data, [
    List<Color>? customColors,
  ]) {
    final colors = customColors ?? generateColors(data.length);

    return List.generate(
      data.length,
      (index) {
        final item = data[index];
        return PieChartData(
          category: item.$1,
          percentage: item.$2,
          color: colors[index],
        );
      },
    );
  }
}
