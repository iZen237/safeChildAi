import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:safechild_ai/models/child.dart';
import 'package:safechild_ai/providers/alert_provider.dart';
import 'package:safechild_ai/providers/auth_provider.dart';
import 'package:safechild_ai/providers/children_provider.dart';
import 'package:safechild_ai/utils/constants.dart';
import 'package:safechild_ai/utils/helpers.dart';
import 'package:safechild_ai/widgets/alert_card.dart';
import 'package:safechild_ai/widgets/child_card.dart';
import 'package:safechild_ai/widgets/stat_card.dart';

/// Tableau de bord principal pour les parents
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final childrenProvider = context.read<ChildrenProvider>();
    final alertProvider = context.read<AlertProvider>();

    await Future.wait([
      childrenProvider.fetchChildren(),
      alertProvider.fetchAlerts(),
    ]);
  }

  void _onNavBarTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        // Dashboard - déjà là
        break;
      case 1:
        context.go('/children');
        break;
      case 2:
        context.go('/alerts');
        break;
      case 3:
        context.go('/reports/all');
        break;
      case 4:
        context.go('/settings');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SafeChild AI'),
        elevation: 0,
        actions: [
          // Badge avec alertes non lues
          Consumer<AlertProvider>(
            builder: (context, alertProvider, _) {
              return Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.notifications_outlined),
                    onPressed: () => context.go('/alerts'),
                  ),
                  if (alertProvider.unreadCount > 0)
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: AppConstants.ERROR_RED,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 20,
                          minHeight: 20,
                        ),
                        child: Center(
                          child: Text(
                            alertProvider.unreadCount.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.go('/settings'),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadData,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.PADDING_MD),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Bienvenue
                Consumer<AuthProvider>(
                  builder: (context, authProvider, _) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Bienvenue, ${authProvider.currentUser?.fullName.split(' ')[0] ?? "Parent"}',
                          style:
                              Theme.of(context).textTheme.headlineSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Supervisez la sécurité numérique de vos enfants',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppConstants.NEUTRAL_GRAY,
                              ),
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: AppConstants.PADDING_LG),

                // Statistiques résumées
                Consumer2<ChildrenProvider, AlertProvider>(
                  builder: (context, childrenProvider, alertProvider, _) {
                    int totalScreenTime = 0;
                    for (final child in childrenProvider.children) {
                      totalScreenTime += child.screenTimeUsedToday;
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Aperçu',
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: AppConstants.PADDING_MD),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              StatCard(
                                label: 'Enfants',
                                value: childrenProvider.childrenCount
                                    .toString(),
                                icon: '👨‍👩‍👧‍👦',
                                backgroundColor: AppConstants.PRIMARY_BLUE,
                              ),
                              const SizedBox(width: AppConstants.PADDING_MD),
                              StatCard(
                                label: 'Alertes non lues',
                                value: alertProvider.unreadCount.toString(),
                                icon: '🔔',
                                backgroundColor: AppConstants.ACCENT_ORANGE,
                              ),
                              const SizedBox(width: AppConstants.PADDING_MD),
                              StatCard(
                                label: 'Temps écran total',
                                value: AppHelpers.formatDuration(totalScreenTime),
                                icon: '⏱️',
                                backgroundColor: AppConstants.SECONDARY_GREEN,
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: AppConstants.PADDING_LG),

                // Liste des enfants
                Consumer<ChildrenProvider>(
                  builder: (context, childrenProvider, _) {
                    if (childrenProvider.isLoading) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    if (childrenProvider.children.isEmpty) {
                      return Center(
                        child: Column(
                          children: [
                            const Text('📭 Aucun enfant ajouté'),
                            const SizedBox(height: 16),
                            ElevatedButton.icon(
                              onPressed: () => context.go('/children'),
                              icon: const Icon(Icons.add),
                              label: const Text('Ajouter un enfant'),
                            ),
                          ],
                        ),
                      );
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Mes enfants',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            TextButton(
                              onPressed: () =>
                                  context.go('/children'),
                              child: const Text('Voir tout'),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppConstants.PADDING_MD),
                        Column(
                          children: List.generate(
                            childrenProvider.children.length,
                            (index) {
                              final child =
                                  childrenProvider.children[index];
                              return Padding(
                                padding: const EdgeInsets.only(
                                  bottom: AppConstants.PADDING_MD,
                                ),
                                child: ChildCard(
                                  child: child,
                                  onTap: () => context.go(
                                    '/children/${child.id}',
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: AppConstants.PADDING_LG),

                // Alertes récentes
                Consumer<AlertProvider>(
                  builder: (context, alertProvider, _) {
                    final recentAlerts = alertProvider.alerts
                        .take(3)
                        .toList();

                    if (recentAlerts.isEmpty) {
                      return Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Alertes récentes',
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
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical:
                                    AppConstants.PADDING_LG,
                              ),
                              child: Text(
                                '✅ Aucune alerte',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium,
                              ),
                            ),
                          ),
                        ],
                      );
                    }

                    return Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                          children: [
                            Text(
                              'Alertes récentes',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                            ),
                            TextButton(
                              onPressed: () =>
                                  context.go('/alerts'),
                              child: const Text('Voir tout'),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: AppConstants.PADDING_MD,
                        ),
                        Column(
                          children: List.generate(
                            recentAlerts.length,
                            (index) {
                              final alert = recentAlerts[index];
                              return Padding(
                                padding: const EdgeInsets
                                    .only(
                                  bottom:
                                      AppConstants.PADDING_MD,
                                ),
                                child: AlertCard(
                                  alert: alert,
                                  onTap: () =>
                                      context.go('/alerts'),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onNavBarTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            label: 'Tableau de bord',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outlined),
            label: 'Enfants',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            label: 'Alertes',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assessment_outlined),
            label: 'Rapports',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: 'Paramètres',
          ),
        ],
      ),
    );
  }
}
