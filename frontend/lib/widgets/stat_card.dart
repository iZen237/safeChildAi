import 'package:flutter/material.dart';
import 'package:safechild_ai/utils/constants.dart';

/// Widget réutilisable pour afficher une carte de statistique
class StatCard extends StatelessWidget {
  final String label;
  final String value;
  final String? icon;
  final Color? backgroundColor;
  final Color? textColor;
  final VoidCallback? onTap;
  final double? width;

  const StatCard({
    Key? key,
    required this.label,
    required this.value,
    this.icon,
    this.backgroundColor,
    this.textColor,
    this.onTap,
    this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? AppConstants.PRIMARY_BLUE;
    final txtColor = textColor ?? Colors.white;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: bgColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(AppConstants.RADIUS_LG),
          border: Border.all(
            color: bgColor.withOpacity(0.3),
            width: 1,
          ),
        ),
        padding: const EdgeInsets.all(AppConstants.PADDING_MD),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icône et label
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppConstants.NEUTRAL_GRAY,
                        fontWeight: FontWeight.w500,
                      ),
                ),
                if (icon != null)
                  Text(
                    icon!,
                    style: const TextStyle(fontSize: 20),
                  ),
              ],
            ),

            const SizedBox(height: AppConstants.PADDING_SM),

            // Valeur
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: bgColor,
                    fontWeight: FontWeight.bold,
                  ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

/// Widget pour afficher plusieurs statistiques en grille
class StatsGrid extends StatelessWidget {
  final List<Map<String, dynamic>> stats;
  final int columns;

  const StatsGrid({
    Key? key,
    required this.stats,
    this.columns = 2,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        childAspectRatio: 1.5,
        crossAxisSpacing: AppConstants.PADDING_MD,
        mainAxisSpacing: AppConstants.PADDING_MD,
      ),
      itemCount: stats.length,
      itemBuilder: (context, index) {
        final stat = stats[index];
        return StatCard(
          label: stat['label'] as String,
          value: stat['value'] as String,
          icon: stat['icon'] as String?,
          backgroundColor: stat['backgroundColor'] as Color?,
          onTap: stat['onTap'] as VoidCallback?,
        );
      },
    );
  }
}
