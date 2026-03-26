# SafeChild AI - Frontend Flutter

## 📱 Description

SafeChild AI est une application mobile Flutter pour la protection numérique intelligente des enfants au Cameroun. Elle permet aux parents de superviser, contrôler et protéger l'utilisation des appareils numériques de leurs enfants.

## 🎯 Fonctionnalités Principales

### Pour les Parents
- **Tableau de bord** : Vue d'ensemble de l'activité numérique de tous les enfants
- **Gestion des enfants** : Ajouter, modifier et supprimer des enfants
- **Alertes intelligentes** : Notifications en temps réel pour les activités suspectes
- **Rapports détaillés** : Analyse hebdomadaire du temps d'écran et des catégories visitées
- **Contrôle parental** : Définir des limites de temps d'écran et des niveaux de restriction
- **Paramètres** : Configuration du profil et des préférences de notification

### Pour les Enfants
- **Interface simplifiée** : Mode enfant avec affichage du temps restant
- **Messages d'encouragement** : Feedback positif sur les bonnes pratiques numériques

## 📁 Structure du Projet

```
safechild-ai/frontend/
├── lib/
│   ├── main.dart                          # Point d'entrée de l'application
│   ├── config/
│   │   ├── app_config.dart               # Configuration globale
│   │   └── router.dart                   # Configuration GoRouter
│   ├── models/
│   │   ├── user.dart                     # Modèle User
│   │   ├── child.dart                    # Modèle Child
│   │   ├── alert.dart                    # Modèle Alert
│   │   └── report.dart                   # Modèles de rapports
│   ├── services/
│   │   ├── api_service.dart              # Service HTTP avec Dio
│   │   ├── auth_service.dart             # Service d'authentification
│   │   ├── children_service.dart         # Service pour les enfants
│   │   ├── alert_service.dart            # Service pour les alertes
│   │   └── report_service.dart           # Service pour les rapports
│   ├── providers/
│   │   ├── auth_provider.dart            # Provider d'authentification
│   │   ├── children_provider.dart        # Provider pour les enfants
│   │   └── alert_provider.dart           # Provider pour les alertes
│   ├── screens/
│   │   ├── splash_screen.dart            # Écran de démarrage
│   │   ├── auth/
│   │   │   ├── login_screen.dart         # Écran de connexion
│   │   │   └── register_screen.dart      # Écran d'inscription
│   │   ├── dashboard/
│   │   │   └── dashboard_screen.dart     # Tableau de bord
│   │   ├── children/
│   │   │   ├── children_list_screen.dart # Liste des enfants
│   │   │   ├── child_detail_screen.dart  # Détails d'un enfant
│   │   │   └── add_child_screen.dart     # Ajouter un enfant
│   │   ├── alerts/
│   │   │   └── alerts_screen.dart        # Écran des alertes
│   │   ├── reports/
│   │   │   └── reports_screen.dart       # Écran des rapports
│   │   ├── settings/
│   │   │   └── settings_screen.dart      # Écran des paramètres
│   │   └── child_mode/
│   │       └── child_mode_screen.dart    # Interface enfant
│   ├── widgets/
│   │   ├── child_card.dart               # Widget carte enfant
│   │   ├── alert_card.dart               # Widget carte alerte
│   │   ├── stat_card.dart                # Widget carte statistique
│   │   ├── screen_time_chart.dart        # Widget graphique temps écran
│   │   └── category_pie_chart.dart       # Widget graphique camembert
│   └── utils/
│       ├── constants.dart                # Constantes de l'app
│       ├── helpers.dart                  # Fonctions utilitaires
│       └── validators.dart               # Validateurs de formulaires
├── assets/
│   ├── images/                           # Images de l'application
│   └── icons/                            # Icônes personnalisées
├── pubspec.yaml                          # Dépendances Flutter
└── README.md                             # Ce fichier
```

## 🎨 Design et Couleurs

### Palette SafeChild AI
- **Bleu Primaire** : #1565C0 - Professionnel et de confiance
- **Vert Secondaire** : #2E7D32 - Sécurité et protection
- **Orange Accent** : #F57C00 - Actions et appels à l'action
- **Vert Succès** : #4CAF50 - Actions positives
- **Orange Avertissement** : #FFC107 - Alertes moyennes
- **Rouge Erreur** : #D32F2F - Alertes critiques

## 🔧 Technologies Utilisées

### Framework et State Management
- **Flutter** : Framework UI mobile (version 3.0+)
- **Provider** : Gestion d'état avec ChangeNotifier
- **Go Router** : Navigation déclarative

### HTTP et API
- **Dio** : Client HTTP avec intercepteurs
- **JSON Serialization** : Conversion JSON automatique

### Stockage
- **Shared Preferences** : Stockage local simple
- **Flutter Secure Storage** : Stockage sécurisé des tokens

### UI et Graphiques
- **FL Chart** : Graphiques (barres, camembert)
- **Cached Network Image** : Images en cache

### Autres
- **Intl** : Internationalisation et localisation
- **Flutter Local Notifications** : Notifications locales

## 🚀 Installation et Démarrage

### Prérequis
- Flutter SDK >= 3.0.0
- Dart >= 3.0.0
- Android Studio / Xcode
- Un device ou émulateur configuré

### Étapes

1. **Cloner le projet**
```bash
cd safechild-ai/frontend
```

2. **Installer les dépendances**
```bash
flutter pub get
```

3. **Générer les fichiers JSON**
```bash
flutter pub run build_runner build
```

4. **Lancer l'application**
```bash
flutter run
```

## 📝 Configuration

### Variables d'environnement
Modifiez `lib/config/app_config.dart` pour configurer :
- `API_BASE_URL` : URL de l'API backend
- `APP_NAME` : Nom de l'application
- Couleurs et constantes

## 🔐 Authentification

### Flux d'authentification
1. L'utilisateur se connecte avec email et mot de passe
2. Le token JWT est stocké de manière sécurisée
3. Le token est automatiquement ajouté aux en-têtes des requêtes
4. Redirection automatique vers le dashboard si authentifié

### Sécurité
- Tokens stockés avec Flutter Secure Storage
- Suppression automatique des tokens expirés
- Validation des mots de passe (min 8 caractères, majuscule, minuscule, chiffre, caractère spécial)

## 📊 Modèles de Données

### User
```dart
User(
  id: String,
  fullName: String,
  email: String,
  phoneNumber: String,
  profilePhotoUrl: String?,
  childrenCount: int,
  subscriptionPlan: String,
  notificationsEnabled: bool
)
```

### Child
```dart
Child(
  id: String,
  name: String,
  age: int,
  deviceId: String,
  dailyScreenTimeLimit: int,
  screenTimeUsedToday: int,
  isOnline: bool,
  restrictionLevel: String,
  blockedWebsites: List<String>,
  blockedApps: List<String>
)
```

### Alert
```dart
Alert(
  id: String,
  type: String,
  description: String,
  severity: String,
  childId: String,
  childName: String?,
  details: String?,
  isRead: bool,
  isResolved: bool,
  timestamp: String
)
```

## 🎯 Fonctionnalités Futures

- [ ] Intégration Google Play et App Store
- [ ] Dark Mode
- [ ] Synchronisation temps réel avec WebSocket
- [ ] Statistiques avancées avec ML
- [ ] Intégration WhatsApp et SMS
- [ ] Support multilingue complet
- [ ] Mode hors ligne

## 🐛 Dépannage

### Erreurs courantes

**"No internet connection"**
- Vérifiez votre connexion réseau
- Vérifiez que l'API backend est accessible
- Modifiez `APP_BASE_URL` si nécessaire

**"Token expired"**
- Reconnectez-vous
- Le token sera automatiquement actualisé

**"Build errors"**
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

## 📞 Support

Pour toute question ou problème, contactez :
- Email : support@safechild-ai.cm
- Site : www.safechild-ai.cm

## 📄 Licence

SafeChild AI © 2024. Tous droits réservés.
