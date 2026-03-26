import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:safechild_ai/providers/auth_provider.dart';
import 'package:safechild_ai/utils/constants.dart';

/// Écran des paramètres
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paramètres'),
      ),
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, _) {
          return ListView(
            children: [
              // Profil
              ListTile(
                title: const Text('Profil'),
                subtitle: Text(
                  authProvider.currentUser?.email ?? 'Non disponible',
                ),
                leading: const Icon(Icons.person_outlined),
                onTap: () {},
              ),
              const Divider(),

              // Notifications
              ListTile(
                title: const Text('Notifications'),
                leading: const Icon(Icons.notifications_outlined),
                trailing: Switch(
                  value: authProvider.currentUser?.notificationsEnabled ??
                      true,
                  onChanged: (value) {},
                ),
              ),
              const Divider(),

              // Abonnement
              ListTile(
                title: const Text('Abonnement'),
                subtitle: Text(
                  'Plan: ${authProvider.currentUser?.subscriptionPlan ?? "Gratuit"}',
                ),
                leading: const Icon(Icons.card_membership_outlined),
                onTap: () {},
              ),
              const Divider(),

              // À propos
              ListTile(
                title: const Text('À propos de SafeChild AI'),
                leading: const Icon(Icons.info_outlined),
                onTap: () {},
              ),

              // Déconnexion
              Padding(
                padding: const EdgeInsets.all(
                  AppConstants.PADDING_MD,
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () => _showLogoutDialog(context),
                    icon: const Icon(Icons.logout),
                    label: const Text('Déconnexion'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppConstants.ERROR_RED,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Déconnexion'),
        content: const Text('Êtes-vous sûr de vouloir vous déconnecter ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              context.read<AuthProvider>().logout();
              Navigator.pop(context);
              context.go('/login');
            },
            child: const Text(
              'Déconnexion',
              style: TextStyle(color: AppConstants.ERROR_RED),
            ),
          ),
        ],
      ),
    );
  }
}
