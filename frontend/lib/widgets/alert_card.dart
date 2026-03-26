import 'package:flutter/material.dart';
import 'package:safechild_ai/models/alert.dart';
import 'package:safechild_ai/utils/constants.dart';
import 'package:safechild_ai/utils/helpers.dart';

/// Widget réutilisable pour afficher une alerte
class AlertCard extends StatelessWidget {
  final Alert alert;
  final VoidCallback onTap;
  final VoidCallback? onMarkAsRead;
  final VoidCallback? onDelete;

  const AlertCard({
    Key? key,
    required this.alert,
    required this.onTap,
    this.onMarkAsRead,
    this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final severityColor = Color(alert.getSeverityColor());

    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: alert.isRead ? 0 : 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.RADIUS_LG),
        ),
        color: alert.isRead
            ? AppConstants.BACKGROUND_WHITE
            : severityColor.withOpacity(0.05),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppConstants.RADIUS_LG),
            border: Border.left(
              color: severityColor,
              width: 4,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.PADDING_MD),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // En-tête avec type et sévérité
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Icône et type
                    Expanded(
                      child: Row(
                        children: [
                          // Icône du type
                          Text(
                            AppHelpers.getAlertIcon(alert.type),
                            style: const TextStyle(fontSize: 24),
                          ),
                          const SizedBox(width: AppConstants.PADDING_MD),
                          // Type et enfant
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppHelpers.getAlertTypeLabel(alert.type),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                if (alert.childName != null)
                                  Text(
                                    'Enfant: ${alert.childName}',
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
                    // Sévérité et menu
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppConstants.PADDING_SM,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: severityColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(
                              AppConstants.RADIUS_SM,
                            ),
                          ),
                          child: Text(
                            alert.severity.toUpperCase(),
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: severityColor,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                        if (!alert.isRead && onMarkAsRead != null)
                          Container(
                            margin:
                                const EdgeInsets.only(top: 4),
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppConstants.ACCENT_ORANGE,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: AppConstants.PADDING_MD),

                // Description
                Text(
                  alert.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                // Détails supplémentaires si présents
                if (alert.details != null && alert.details!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(
                      top: AppConstants.PADDING_SM,
                    ),
                    child: Text(
                      'Détails: ${alert.details}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppConstants.NEUTRAL_GRAY,
                            fontStyle: FontStyle.italic,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                const SizedBox(height: AppConstants.PADDING_MD),

                // Pied de page avec timestamp et actions
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Timestamp
                    Text(
                      AppHelpers.getRelativeDateLabel(
                        AppHelpers.parseDateTime(alert.timestamp),
                      ),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppConstants.NEUTRAL_GRAY,
                          ),
                    ),
                    // Actions
                    Row(
                      children: [
                        if (!alert.isRead && onMarkAsRead != null)
                          TextButton.icon(
                            onPressed: onMarkAsRead,
                            icon: const Icon(Icons.done, size: 16),
                            label: const Text('Lire'),
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppConstants.PADDING_SM,
                              ),
                              foregroundColor: AppConstants.PRIMARY_BLUE,
                            ),
                          ),
                        if (onDelete != null)
                          IconButton(
                            onPressed: onDelete,
                            icon: const Icon(Icons.delete_outline),
                            iconSize: 18,
                            color: AppConstants.NEUTRAL_GRAY,
                            constraints: const BoxConstraints.tightFor(
                              width: 32,
                              height: 32,
                            ),
                            padding: EdgeInsets.zero,
                          ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
