import 'package:flutter/material.dart';
import 'package:safechild_ai/utils/constants.dart';

/// Écran affichant les rapports
class ReportsScreen extends StatefulWidget {
  final String childId;

  const ReportsScreen({
    Key? key,
    required this.childId,
  }) : super(key: key);

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rapports'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.PADDING_MD),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Rapports de supervision',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: AppConstants.PADDING_MD),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(
                  AppConstants.PADDING_MD,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cette semaine',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 16),
                    ListTile(
                      title: const Text('Temps d\'écran total'),
                      subtitle: const Text('À charger...'),
                      trailing: const Icon(Icons.arrow_forward),
                    ),
                    ListTile(
                      title: const Text('Catégories visitées'),
                      subtitle: const Text('À charger...'),
                      trailing: const Icon(Icons.arrow_forward),
                    ),
                    ListTile(
                      title: const Text('Domaines principaux'),
                      subtitle: const Text('À charger...'),
                      trailing: const Icon(Icons.arrow_forward),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
