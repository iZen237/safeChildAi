import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:safechild_ai/providers/alert_provider.dart';
import 'package:safechild_ai/utils/constants.dart';
import 'package:safechild_ai/widgets/alert_card.dart';

/// Écran affichant les alertes
class AlertsScreen extends StatefulWidget {
  const AlertsScreen({Key? key}) : super(key: key);

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  String _filterType = 'ALL';

  @override
  void initState() {
    super.initState();
    context.read<AlertProvider>().fetchAlerts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alertes'),
      ),
      body: Column(
        children: [
          // Filtres
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(AppConstants.PADDING_MD),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('Toutes'),
                  selected: _filterType == 'ALL',
                  onSelected: (selected) {
                    setState(() => _filterType = 'ALL');
                    context
                        .read<AlertProvider>()
                        .fetchAlerts();
                  },
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Non lues'),
                  selected: _filterType == 'UNREAD',
                  onSelected: (selected) {
                    setState(() => _filterType = 'UNREAD');
                    context
                        .read<AlertProvider>()
                        .fetchUnreadAlerts();
                  },
                ),
              ],
            ),
          ),
          // Liste des alertes
          Expanded(
            child: Consumer<AlertProvider>(
              builder: (context, provider, _) {
                if (provider.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (provider.alerts.isEmpty) {
                  return Center(
                    child: Text(
                      _filterType == 'UNREAD'
                          ? '✅ Aucune alerte non lue'
                          : '✅ Aucune alerte',
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium,
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(
                    AppConstants.PADDING_MD,
                  ),
                  itemCount: provider.alerts.length,
                  itemBuilder: (context, index) {
                    final alert = provider.alerts[index];
                    return Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppConstants.PADDING_MD,
                      ),
                      child: AlertCard(
                        alert: alert,
                        onTap: () {},
                        onMarkAsRead: !alert.isRead
                            ? () =>
                                provider.markAsRead(alert.id)
                            : null,
                        onDelete: () =>
                            provider.deleteAlert(alert.id),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
