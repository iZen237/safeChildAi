import 'package:flutter/material.dart';
import 'package:safechild_ai/models/child.dart';
import 'package:safechild_ai/utils/constants.dart';
import 'package:safechild_ai/utils/helpers.dart';

/// Widget réutilisable pour afficher une carte enfant
class ChildCard extends StatelessWidget {
  final Child child;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  const ChildCard({
    Key? key,
    required this.child,
    required this.onTap,
    this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenTimePercentage = child.getScreenTimePercentage();
    final remainingTime = child.getRemainingScreenTime();

    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.RADIUS_LG),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppConstants.RADIUS_LG),
            border: Border.left(
              color: child.isOnline
                  ? AppConstants.SUCCESS_GREEN
                  : AppConstants.NEUTRAL_GRAY,
              width: 4,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.PADDING_MD),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // En-tête avec nom et statut
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Avatar et nom
                    Expanded(
                      child: Row(
                        children: [
                          // Avatar
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppHelpers.getColorFromString(child.name),
                            ),
                            child: Center(
                              child: Text(
                                AppHelpers.getInitials(child.name),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ),
                          ),
                          const SizedBox(width: AppConstants.PADDING_MD),
                          // Nom et âge
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  child.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  '${child.age} ans',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: AppConstants.NEUTRAL_GRAY,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Statut et menu
                    Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppConstants.PADDING_SM,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: child.isOnline
                                ? AppConstants.SUCCESS_GREEN.withOpacity(0.1)
                                : AppConstants.NEUTRAL_GRAY.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(
                              AppConstants.RADIUS_SM,
                            ),
                          ),
                          child: Text(
                            child.isOnline ? '🟢 En ligne' : '⚫ Hors ligne',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: child.isOnline
                                      ? AppConstants.SUCCESS_GREEN
                                      : AppConstants.NEUTRAL_GRAY,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                        if (onDelete != null)
                          PopupMenuButton<String>(
                            itemBuilder: (BuildContext context) => [
                              PopupMenuItem<String>(
                                value: 'delete',
                                child: const Row(
                                  children: [
                                    Icon(Icons.delete,
                                        color: AppConstants.ERROR_RED),
                                    SizedBox(width: 8),
                                    Text('Supprimer'),
                                  ],
                                ),
                              ),
                            ],
                            onSelected: (value) {
                              if (value == 'delete') {
                                onDelete?.call();
                              }
                            },
                          ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: AppConstants.PADDING_MD),

                // Temps d'écran
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Temps d\'écran',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Text(
                      '${AppHelpers.formatDuration(child.screenTimeUsedToday)} / ${AppHelpers.formatDuration(child.dailyScreenTimeLimit)}',
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Barre de progression
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppConstants.RADIUS_SM),
                  child: LinearProgressIndicator(
                    value: screenTimePercentage,
                    minHeight: 8,
                    backgroundColor: AppConstants.LIGHT_GRAY,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      screenTimePercentage > 0.8
                          ? AppConstants.ERROR_RED
                          : screenTimePercentage > 0.5
                              ? AppConstants.WARNING_YELLOW
                              : AppConstants.SUCCESS_GREEN,
                    ),
                  ),
                ),

                const SizedBox(height: AppConstants.PADDING_MD),

                // Temps restant
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.PADDING_SM,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppConstants.INFO_BLUE.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(
                      AppConstants.RADIUS_SM,
                    ),
                  ),
                  child: Text(
                    child.isScreenTimeLimitExceeded()
                        ? '⏸️ Limite atteinte'
                        : '⏱️ ${AppHelpers.formatDuration(remainingTime)} restant',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: child.isScreenTimeLimitExceeded()
                              ? AppConstants.ERROR_RED
                              : AppConstants.INFO_BLUE,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
