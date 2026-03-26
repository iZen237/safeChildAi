import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:safechild_ai/utils/constants.dart';

/// Classe utilitaire contenant des fonctions d'aide réutilisables
class AppHelpers {
  /// Formate une durée en minutes en format lisible (ex: "2h 30min")
  static String formatDuration(int minutes) {
    if (minutes < 60) {
      return '$minutes min';
    }
    final hours = minutes ~/ 60;
    final remainingMinutes = minutes % 60;
    if (remainingMinutes == 0) {
      return '${hours}h';
    }
    return '${hours}h ${remainingMinutes}min';
  }

  /// Formate une durée en secondes en format lisible
  static String formatDurationFromSeconds(int seconds) {
    return formatDuration(seconds ~/ 60);
  }

  /// Formate une date au format court (ex: "15/03/2024")
  static String formatDateShort(DateTime date) {
    return DateFormat(AppConstants.DATE_FORMAT_SHORT).format(date);
  }

  /// Formate une date au format long (ex: "Samedi 15 Mars 2024")
  static String formatDateLong(DateTime date) {
    return DateFormat(AppConstants.DATE_FORMAT_LONG, 'fr_FR').format(date);
  }

  /// Formate une heure (ex: "14:30")
  static String formatTime(DateTime dateTime) {
    return DateFormat(AppConstants.TIME_FORMAT).format(dateTime);
  }

  /// Formate une date et heure complète
  static String formatDateTime(DateTime dateTime) {
    return DateFormat(AppConstants.DATETIME_FORMAT).format(dateTime);
  }

  /// Convertit un string ISO 8601 en DateTime
  static DateTime parseDateTime(String dateTimeString) {
    return DateTime.parse(dateTimeString);
  }

  /// Obtient la couleur associée à un niveau de sévérité d'alerte
  static Color getSeverityColor(String severity) {
    switch (severity.toUpperCase()) {
      case 'HIGH':
        return AppConstants.ERROR_RED;
      case 'MEDIUM':
        return AppConstants.ACCENT_ORANGE;
      case 'LOW':
        return AppConstants.INFO_BLUE;
      default:
        return AppConstants.NEUTRAL_GRAY;
    }
  }

  /// Obtient l'icône émoji pour une catégorie
  static String getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'réseaux sociaux':
      case 'social media':
        return '📱';
      case 'gaming':
        return '🎮';
      case 'éducation':
      case 'education':
        return '📚';
      case 'divertissement':
      case 'entertainment':
        return '🎬';
      case 'shopping':
        return '🛍️';
      case 'vidéos':
      case 'videos':
        return '🎥';
      case 'nouvelles':
      case 'news':
        return '📰';
      default:
        return '📄';
    }
  }

  /// Obtient l'icône pour un type d'alerte
  static String getAlertIcon(String alertType) {
    return AppConstants.ALERT_ICONS[alertType] ?? 'ℹ️';
  }

  /// Obtient le label français pour un type d'alerte
  static String getAlertTypeLabel(String alertType) {
    switch (alertType.toUpperCase()) {
      case 'INAPPROPRIATE_CONTENT':
        return 'Contenu inapproprié';
      case 'EXCESSIVE_SCREEN_TIME':
        return 'Temps d\'écran excessif';
      case 'DANGEROUS_WEBSITE':
        return 'Site web dangereux';
      case 'BULLYING_DETECTION':
        return 'Harcèlement détecté';
      case 'LOCATION_ALERT':
        return 'Alerte de localisation';
      case 'DEVICE_LOW_BATTERY':
        return 'Batterie faible';
      default:
        return 'Alerte';
    }
  }

  /// Vérifie si une date est aujourd'hui
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  /// Vérifie si une date est hier
  static bool isYesterday(DateTime date) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return date.year == yesterday.year &&
        date.month == yesterday.month &&
        date.day == yesterday.day;
  }

  /// Obtient un label lisible pour une date (ex: "Aujourd'hui", "Hier", "15/03/2024")
  static String getRelativeDateLabel(DateTime date) {
    if (isToday(date)) {
      return 'Aujourd\'hui';
    } else if (isYesterday(date)) {
      return 'Hier';
    } else {
      return formatDateShort(date);
    }
  }

  /// Calcule le pourcentage d'utilisation du temps d'écran
  static String getScreenTimePercentage(int used, int limit) {
    if (limit == 0) return '0%';
    final percentage = ((used / limit) * 100).toStringAsFixed(1);
    return '$percentage%';
  }

  /// Obtient le statut de batterie (ex: "Faible")
  static String getBatteryStatus(int percentage) {
    if (percentage <= 20) {
      return 'Faible';
    } else if (percentage <= 50) {
      return 'Moyen';
    } else {
      return 'Bon';
    }
  }

  /// Formate un numéro de téléphone camerounais
  static String formatPhoneNumber(String phone) {
    // Enlever tous les caractères non numériques
    final cleaned = phone.replaceAll(RegExp(r'\D'), '');

    // Si commence par +237 ou 237, formater comme +237 XXX XXX XXX
    if (cleaned.startsWith('237')) {
      if (cleaned.length == 12) {
        return '+237 ${cleaned.substring(3, 6)} ${cleaned.substring(6, 9)} ${cleaned.substring(9)}';
      }
    }
    // Si commence par 6, 7, 5, c'est le numéro national
    else if (cleaned.startsWith('6') ||
        cleaned.startsWith('7') ||
        cleaned.startsWith('5')) {
      if (cleaned.length == 9) {
        return '+237 ${cleaned.substring(0, 3)} ${cleaned.substring(3, 6)} ${cleaned.substring(6)}';
      }
    }

    return phone;
  }

  /// Obtient le jour de la semaine en français
  static String getDayOfWeek(DateTime date) {
    final days = [
      'Lundi',
      'Mardi',
      'Mercredi',
      'Jeudi',
      'Vendredi',
      'Samedi',
      'Dimanche',
    ];
    return days[date.weekday - 1];
  }

  /// Obtient le mois en français
  static String getMonth(int month) {
    final months = [
      'Janvier',
      'Février',
      'Mars',
      'Avril',
      'Mai',
      'Juin',
      'Juillet',
      'Août',
      'Septembre',
      'Octobre',
      'Novembre',
      'Décembre',
    ];
    return months[month - 1];
  }

  /// Génère un ID aléatoire
  static String generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }

  /// Obtient l'initiale d'un nom complet
  static String getInitials(String fullName) {
    final parts = fullName.split(' ');
    if (parts.isEmpty) return '?';
    return parts.first[0].toUpperCase() +
        (parts.length > 1 ? parts.last[0].toUpperCase() : '');
  }

  /// Formate un grand nombre avec séparateur
  static String formatNumber(int number) {
    return NumberFormat('#,##0', 'fr_FR').format(number);
  }

  /// Crée une couleur aléatoire basée sur un string (ex: pour avatar)
  static Color getColorFromString(String value) {
    final colors = [
      const Color(0xFF1565C0), // Bleu SafeChild
      const Color(0xFF2E7D32), // Vert SafeChild
      const Color(0xFFF57C00), // Orange SafeChild
      const Color(0xFF00796B), // Teal
      const Color(0xFF6A1B9A), // Purple
      const Color(0xFFC2185B), // Pink
      const Color(0xFFD32F2F), // Red
    ];

    final hash = value.hashCode % colors.length;
    return colors.abs() < colors.length ? colors[hash.abs()] : colors[0];
  }

  /// Formate un email pour l'affichage (ex: m***@gmail.com)
  static String maskEmail(String email) {
    if (email.length < 5) return email;
    final parts = email.split('@');
    if (parts.length != 2) return email;

    final localPart = parts[0];
    final domain = parts[1];

    if (localPart.length <= 2) {
      return '${localPart[0]}***@$domain';
    }

    return '${localPart[0]}${'*' * (localPart.length - 2)}${localPart[localPart.length - 1]}@$domain';
  }
}
