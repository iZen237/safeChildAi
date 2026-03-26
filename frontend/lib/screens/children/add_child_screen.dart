import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:safechild_ai/models/child.dart';
import 'package:safechild_ai/providers/auth_provider.dart';
import 'package:safechild_ai/providers/children_provider.dart';
import 'package:safechild_ai/utils/constants.dart';
import 'package:safechild_ai/utils/validators.dart';

/// Écran pour ajouter un nouvel enfant
class AddChildScreen extends StatefulWidget {
  const AddChildScreen({Key? key}) : super(key: key);

  @override
  State<AddChildScreen> createState() => _AddChildScreenState();
}

class _AddChildScreenState extends State<AddChildScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _deviceIdController = TextEditingController();
  int _screenTimeLimit = 180;
  String _restrictionLevel = 'MODERATE';

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _deviceIdController.dispose();
    super.dispose();
  }

  Future<void> _handleAddChild() async {
    if (_formKey.currentState!.validate()) {
      final authProvider = context.read<AuthProvider>();
      final childrenProvider = context.read<ChildrenProvider>();

      final child = Child(
        id: '',
        name: _nameController.text.trim(),
        age: int.parse(_ageController.text),
        deviceId: _deviceIdController.text.trim(),
        dailyScreenTimeLimit: _screenTimeLimit,
        restrictionLevel: _restrictionLevel,
        parentId: authProvider.currentUser?.id ?? '',
      );

      final success = await childrenProvider.addChild(child);

      if (!mounted) return;

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Enfant ajouté avec succès'),
          ),
        );
        context.go('/children');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              childrenProvider.errorMessage ??
                  'Erreur lors de l\'ajout',
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter un enfant'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.PADDING_MD),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Nom
              Text(
                'Informations de base',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: AppConstants.PADDING_MD),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nom de l\'enfant',
                  prefixIcon: Icon(Icons.person_outlined),
                ),
                validator: AppValidators.validateName,
              ),
              const SizedBox(height: AppConstants.PADDING_MD),

              // Âge
              TextFormField(
                controller: _ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Âge',
                  prefixIcon: Icon(Icons.cake_outlined),
                ),
                validator: AppValidators.validateAge,
              ),
              const SizedBox(height: AppConstants.PADDING_MD),

              // ID appareil
              TextFormField(
                controller: _deviceIdController,
                decoration: const InputDecoration(
                  labelText: 'ID de l\'appareil',
                  prefixIcon: Icon(Icons.devices_outlined),
                  helperText: 'IMEI ou UUID unique',
                ),
                validator: AppValidators.validateDeviceId,
              ),
              const SizedBox(height: AppConstants.PADDING_LG),

              // Limite temps d'écran
              Text(
                'Contrôle parental',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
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
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Limite de temps d\'écran'),
                          Text(
                            '$_screenTimeLimit min',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Slider(
                        value: _screenTimeLimit.toDouble(),
                        min: 15,
                        max: 480,
                        divisions: 93,
                        label: '$_screenTimeLimit min',
                        onChanged: (value) {
                          setState(() {
                            _screenTimeLimit = value.toInt();
                          });
                        },
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Temps recommandé: 120-240 minutes',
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
              ),
              const SizedBox(height: AppConstants.PADDING_MD),

              // Niveau de restriction
              Text(
                'Niveau de restriction',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 8),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment<String>(
                    value: 'LIGHT',
                    label: Text('Léger'),
                  ),
                  ButtonSegment<String>(
                    value: 'MODERATE',
                    label: Text('Modéré'),
                  ),
                  ButtonSegment<String>(
                    value: 'STRICT',
                    label: Text('Strict'),
                  ),
                ],
                selected: {_restrictionLevel},
                onSelectionChanged: (newSelection) {
                  setState(() {
                    _restrictionLevel = newSelection.first;
                  });
                },
              ),
              const SizedBox(height: AppConstants.PADDING_LG),

              // Bouton d'ajout
              Consumer<ChildrenProvider>(
                builder: (context, provider, _) {
                  return SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: provider.isLoading
                          ? null
                          : _handleAddChild,
                      icon: const Icon(Icons.add),
                      label: const Text('Ajouter l\'enfant'),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
