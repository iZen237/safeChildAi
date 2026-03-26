import 'package:flutter/material.dart';
import 'package:safechild_ai/config/app_config.dart';

/// Classe contenant toutes les constantes de design de l'application
class AppConstants {
  // Couleurs SafeChild AI
  static const Color PRIMARY_BLUE = Color(AppConfig.PRIMARY_BLUE);
  static const Color SECONDARY_GREEN = Color(AppConfig.SECONDARY_GREEN);
  static const Color ACCENT_ORANGE = Color(AppConfig.ACCENT_ORANGE);

  // Couleurs additionnelles
  static const Color SUCCESS_GREEN = Color(AppConfig.SUCCESS_GREEN);
  static const Color WARNING_YELLOW = Color(AppConfig.WARNING_YELLOW);
  static const Color ERROR_RED = Color(AppConfig.ERROR_RED);
  static const Color INFO_BLUE = Color(AppConfig.INFO_BLUE);
  static const Color NEUTRAL_GRAY = Color(AppConfig.NEUTRAL_GRAY);
  static const Color LIGHT_GRAY = Color(AppConfig.LIGHT_GRAY);
  static const Color DARK_GRAY = Color(AppConfig.DARK_GRAY);
  static const Color BACKGROUND_WHITE = Color(AppConfig.BACKGROUND_WHITE);

  // Dégradés
  static const LinearGradient PRIMARY_GRADIENT = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [PRIMARY_BLUE, SECONDARY_GREEN],
  );

  static const LinearGradient ACCENT_GRADIENT = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [ACCENT_ORANGE, PRIMARY_BLUE],
  );

  // Espacements
  static const double PADDING_XS = 4.0;
  static const double PADDING_SM = 8.0;
  static const double PADDING_MD = 16.0;
  static const double PADDING_LG = 24.0;
  static const double PADDING_XL = 32.0;

  // Rayons de bordure
  static const double RADIUS_SM = 4.0;
  static const double RADIUS_MD = 8.0;
  static const double RADIUS_LG = 12.0;
  static const double RADIUS_XL = 20.0;

  // Tailles de police
  static const double FONT_SIZE_XS = 10.0;
  static const double FONT_SIZE_SM = 12.0;
  static const double FONT_SIZE_MD = 14.0;
  static const double FONT_SIZE_LG = 16.0;
  static const double FONT_SIZE_XL = 18.0;
  static const double FONT_SIZE_2XL = 24.0;
  static const double FONT_SIZE_3XL = 28.0;

  // Ombres
  static const BoxShadow SHADOW_SM = BoxShadow(
    color: Colors.black12,
    blurRadius: 2,
    offset: Offset(0, 1),
  );

  static const BoxShadow SHADOW_MD = BoxShadow(
    color: Colors.black15,
    blurRadius: 4,
    offset: Offset(0, 2),
  );

  static const BoxShadow SHADOW_LG = BoxShadow(
    color: Colors.black20,
    blurRadius: 8,
    offset: Offset(0, 4),
  );

  // Durées d'animation
  static const Duration ANIMATION_DURATION_SHORT = Duration(milliseconds: 200);
  static const Duration ANIMATION_DURATION_MEDIUM = Duration(milliseconds: 300);
  static const Duration ANIMATION_DURATION_LONG = Duration(milliseconds: 500);

  // Messages d'erreur
  static const String ERROR_NETWORK = 'Erreur réseau. Vérifiez votre connexion.';
  static const String ERROR_INVALID_EMAIL = 'Adresse email invalide';
  static const String ERROR_INVALID_PASSWORD = 'Le mot de passe doit contenir au moins 8 caractères';
  static const String ERROR_PASSWORD_MISMATCH = 'Les mots de passe ne correspondent pas';
  static const String ERROR_INVALID_PHONE = 'Numéro de téléphone invalide';
  static const String ERROR_FIELD_REQUIRED = 'Ce champ est obligatoire';
  static const String ERROR_LOGIN_FAILED = 'Identifiants invalides';
  static const String ERROR_REGISTER_FAILED = 'Erreur lors de l\'enregistrement';

  // Messages de succès
  static const String SUCCESS_LOGIN = 'Connexion réussie';
  static const String SUCCESS_REGISTER = 'Inscription réussie';
  static const String SUCCESS_LOGOUT = 'Déconnecté avec succès';
  static const String SUCCESS_UPDATE = 'Mise à jour réussie';
  static const String SUCCESS_DELETE = 'Suppression réussie';
  static const String SUCCESS_CHILD_ADDED = 'Enfant ajouté avec succès';

  // Textes génériques
  static const String APP_NAME = 'SafeChild AI';
  static const String LOADING = 'Chargement...';
  static const String RETRY = 'Réessayer';
  static const String CANCEL = 'Annuler';
  static const String SAVE = 'Enregistrer';
  static const String DELETE = 'Supprimer';
  static const String EDIT = 'Modifier';
  static const String ADD = 'Ajouter';
  static const String LOGOUT = 'Déconnexion';
  static const String NO_DATA = 'Aucune donnée';
  static const String BACK = 'Retour';

  // Textes pour la restriction des enfants
  static const Map<String, String> RESTRICTION_LEVELS = {
    'STRICT': 'Strict - Contrôle complet',
    'MODERATE': 'Modéré - Équilibré',
    'LIGHT': 'Léger - Moins restrictif',
  };

  // Catégories de contenu
  static const List<String> CONTENT_CATEGORIES = [
    'Réseaux Sociaux',
    'Gaming',
    'Éducation',
    'Divertissement',
    'Shopping',
    'Vidéos',
    'Nouvelles',
    'Autre',
  ];

  // Icônes d'alertes
  static const Map<String, String> ALERT_ICONS = {
    'INAPPROPRIATE_CONTENT': '⚠️',
    'EXCESSIVE_SCREEN_TIME': '⏱️',
    'DANGEROUS_WEBSITE': '🚨',
    'BULLYING_DETECTION': '💔',
    'LOCATION_ALERT': '📍',
    'DEVICE_LOW_BATTERY': '🔋',
  };

  // Formats de date
  static const String DATE_FORMAT_SHORT = 'dd/MM/yyyy';
  static const String DATE_FORMAT_LONG = 'EEEE dd MMMM yyyy';
  static const String TIME_FORMAT = 'HH:mm';
  static const String DATETIME_FORMAT = 'dd/MM/yyyy HH:mm';
}

/// Classe pour les textes localisés
class AppStrings {
  // Authentification
  static const String LOGIN_TITLE = 'Connexion';
  static const String LOGIN_SUBTITLE = 'Bienvenue sur SafeChild AI';
  static const String LOGIN_EMAIL = 'Email';
  static const String LOGIN_PASSWORD = 'Mot de passe';
  static const String LOGIN_BUTTON = 'Se connecter';
  static const String FORGOT_PASSWORD = 'Mot de passe oublié ?';
  static const String NO_ACCOUNT = 'Pas encore de compte ?';
  static const String CREATE_ACCOUNT = 'Créer un compte';

  static const String REGISTER_TITLE = 'Inscription';
  static const String REGISTER_SUBTITLE = 'Protégez vos enfants dès maintenant';
  static const String REGISTER_FULLNAME = 'Nom complet';
  static const String REGISTER_EMAIL = 'Email';
  static const String REGISTER_PHONE = 'Téléphone';
  static const String REGISTER_PASSWORD = 'Mot de passe';
  static const String REGISTER_CONFIRM_PASSWORD = 'Confirmer le mot de passe';
  static const String REGISTER_BUTTON = 'S\'inscrire';
  static const String HAVE_ACCOUNT = 'Vous avez déjà un compte ?';

  // Tableau de bord
  static const String DASHBOARD_TITLE = 'Tableau de bord';
  static const String DASHBOARD_OVERVIEW = 'Aperçu';
  static const String DASHBOARD_CHILDREN_COUNT = 'Enfants';
  static const String DASHBOARD_UNREAD_ALERTS = 'Alertes non lues';
  static const String DASHBOARD_TOTAL_SCREEN_TIME = 'Temps d\'écran total';
  static const String DASHBOARD_RECENT_ALERTS = 'Alertes récentes';

  // Enfants
  static const String CHILDREN_TITLE = 'Mes enfants';
  static const String CHILDREN_ADD = 'Ajouter un enfant';
  static const String CHILD_NAME = 'Nom';
  static const String CHILD_AGE = 'Âge';
  static const String CHILD_DEVICE_ID = 'ID de l\'appareil';
  static const String CHILD_SCREEN_TIME_LIMIT = 'Limite de temps d\'écran';
  static const String CHILD_ONLINE = 'En ligne';
  static const String CHILD_OFFLINE = 'Hors ligne';

  // Alertes
  static const String ALERTS_TITLE = 'Alertes';
  static const String ALERTS_ALL = 'Toutes les alertes';
  static const String ALERTS_UNREAD = 'Non lues';
  static const String ALERTS_BY_CHILD = 'Par enfant';
  static const String ALERTS_NO_NEW = 'Aucune nouvelle alerte';

  // Rapports
  static const String REPORTS_TITLE = 'Rapports';
  static const String REPORTS_WEEKLY = 'Rapport hebdomadaire';
  static const String REPORTS_SCREEN_TIME = 'Temps d\'écran';
  static const String REPORTS_CATEGORIES = 'Catégories';
  static const String REPORTS_TOP_DOMAINS = 'Domaines principaux';

  // Paramètres
  static const String SETTINGS_TITLE = 'Paramètres';
  static const String SETTINGS_PROFILE = 'Profil';
  static const String SETTINGS_NOTIFICATIONS = 'Notifications';
  static const String SETTINGS_SUBSCRIPTION = 'Abonnement';
  static const String SETTINGS_ABOUT = 'À propos';
  static const String SETTINGS_LOGOUT = 'Déconnexion';

  // Interface enfant
  static const String CHILD_MODE_TITLE = 'Mode Enfant';
  static const String CHILD_MODE_REMAINING_TIME = 'Temps restant';
  static const String CHILD_MODE_ALLOWED_APPS = 'Applications autorisées';
  static const String CHILD_MODE_ENCOURAGEMENT = 'Excellent travail !';
}
