import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:safechild_ai/providers/children_provider.dart';
import 'package:safechild_ai/utils/constants.dart';
import 'package:safechild_ai/utils/helpers.dart';

/// Écran affichant les détails d'un enfant
class ChildDetailScreen extends StatefulWidget {
  final String childId;

  const ChildDetailScreen({
    Key? key,
    required this.childId,
  }) : super(key: key);

  @override
  State<ChildDetailScreen> createState() => _ChildDetailScreenState();
}

class _ChildDetailScreenState extends State<ChildDetailScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ChildrenProvider>().getChildById(widget.childId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Détails de l\'enfant'),
      ),
      body: Consumer<ChildrenProvider>(
        builder: (context, provider, _) {
          final child = provider.selectedChild;

          if (child == null) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.PADDING_MD),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profil enfant
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(
                      AppConstants.PADDING_MD,
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppHelpers.getColorFromString(
                              child.name,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              AppHelpers.getInitials(child.name),
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(
                                    color: Colors.white,
                                  ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: AppConstants.PADDING_MD,
                        ),
                        Text(
                          child.name,
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall,
                        ),
                        Text(
                          '${child.age} ans',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium,
                        ),
                        const SizedBox(
                          height: AppConstants.PADDING_MD,
                        ),
                        Chip(
                          label: Text(
                            child.isOnline
                                ? '🟢 En ligne'
                                : '⚫ Hors ligne',
                          ),
                          backgroundColor:
                              AppConstants.PRIMARY_BLUE.withOpacity(0.1),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppConstants.PADDING_LG),

                // Temps d'écran
                Text(
                  'Temps d\'écran',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(
                  height: AppConstants.PADDING_MD,
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(
                      AppConstants.PADDING_MD,
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Utilisé aujourd\'hui'),
                            Text(
                              AppHelpers.formatDuration(
                                child.screenTimeUsedToday,
                              ),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(
                            AppConstants.RADIUS_SM,
                          ),
                          child: LinearProgressIndicator(
                            value: child.getScreenTimePercentage(),
                            minHeight: 8,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Limite quotidienne'),
                            Text(
                              AppHelpers.formatDuration(
                                child.dailyScreenTimeLimit,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppConstants.PADDING_LG),

                // Informations
                Text(
                  'Informations',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(
                  height: AppConstants.PADDING_MD,
                ),
                ListTile(
                  title: const Text('ID de l\'appareil'),
                  subtitle: Text(child.deviceId),
                ),
                ListTile(
                  title: const Text('Niveau de restriction'),
                  subtitle: Text(
                    AppConstants
                        .RESTRICTION_LEVELS[child.restrictionLevel] ??
                        child.restrictionLevel,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
