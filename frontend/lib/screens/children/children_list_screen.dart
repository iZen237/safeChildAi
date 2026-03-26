import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:safechild_ai/models/child.dart';
import 'package:safechild_ai/providers/children_provider.dart';
import 'package:safechild_ai/utils/constants.dart';
import 'package:safechild_ai/widgets/child_card.dart';

/// Écran affichant la liste des enfants
class ChildrenListScreen extends StatefulWidget {
  const ChildrenListScreen({Key? key}) : super(key: key);

  @override
  State<ChildrenListScreen> createState() => _ChildrenListScreenState();
}

class _ChildrenListScreenState extends State<ChildrenListScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ChildrenProvider>().fetchChildren();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes enfants'),
      ),
      body: Consumer<ChildrenProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.children.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Aucun enfant ajouté',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () => context.go('/children/add'),
                    icon: const Icon(Icons.add),
                    label: const Text('Ajouter un enfant'),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(AppConstants.PADDING_MD),
            itemCount: provider.children.length,
            itemBuilder: (context, index) {
              final child = provider.children[index];
              return Padding(
                padding: const EdgeInsets.only(
                  bottom: AppConstants.PADDING_MD,
                ),
                child: ChildCard(
                  child: child,
                  onTap: () => context.go('/children/${child.id}'),
                  onDelete: () => _showDeleteDialog(context, child, provider),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/children/add'),
        icon: const Icon(Icons.add),
        label: const Text('Ajouter un enfant'),
      ),
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    Child child,
    ChildrenProvider provider,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer cet enfant ?'),
        content: Text('${child.name} sera supprimé définitivement.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              provider.deleteChild(child.id);
              Navigator.pop(context);
            },
            child: const Text(
              'Supprimer',
              style: TextStyle(color: AppConstants.ERROR_RED),
            ),
          ),
        ],
      ),
    );
  }
}
