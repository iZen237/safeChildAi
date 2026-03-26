import 'package:safechild_ai/models/alert.dart';
import 'package:safechild_ai/services/api_service.dart';

/// Service pour gérer les alertes dans SafeChild AI
class AlertService {
  final ApiService _apiService = ApiService();

  /// Instance unique du service (Singleton)
  static final AlertService _instance = AlertService._internal();

  factory AlertService() {
    return _instance;
  }

  AlertService._internal();

  /// Récupère toutes les alertes de l'utilisateur connecté
  /// [limit] - Nombre maximum d'alertes à récupérer
  /// [offset] - Décalage pour la pagination
  Future<List<Alert>> getAlerts({int limit = 50, int offset = 0}) async {
    try {
      final response = await _apiService.get(
        '/alerts',
        queryParameters: {
          'limit': limit,
          'offset': offset,
        },
      );

      if (response is List) {
        return response
            .map((alert) => Alert.fromJson(alert as Map<String, dynamic>))
            .toList();
      } else if (response is Map && response['alerts'] is List) {
        return (response['alerts'] as List)
            .map((alert) => Alert.fromJson(alert as Map<String, dynamic>))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      print('Erreur lors de la récupération des alertes: $e');
      return [];
    }
  }

  /// Récupère les alertes non lues
  Future<List<Alert>> getUnreadAlerts() async {
    try {
      final response = await _apiService.get(
        '/alerts',
        queryParameters: {'isRead': false},
      );

      if (response is List) {
        return response
            .map((alert) => Alert.fromJson(alert as Map<String, dynamic>))
            .toList();
      } else if (response is Map && response['alerts'] is List) {
        return (response['alerts'] as List)
            .map((alert) => Alert.fromJson(alert as Map<String, dynamic>))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      print('Erreur lors de la récupération des alertes non lues: $e');
      return [];
    }
  }

  /// Récupère le nombre d'alertes non lues
  Future<int> getUnreadAlertsCount() async {
    try {
      final response = await _apiService.get('/alerts/count/unread');
      if (response is Map && response['count'] is int) {
        return response['count'] as int;
      }
      return 0;
    } catch (e) {
      print('Erreur lors du comptage des alertes non lues: $e');
      return 0;
    }
  }

  /// Récupère les alertes pour un enfant spécifique
  /// [childId] - ID de l'enfant
  Future<List<Alert>> getAlertsByChild(String childId) async {
    try {
      final response = await _apiService.get(
        '/alerts',
        queryParameters: {'childId': childId},
      );

      if (response is List) {
        return response
            .map((alert) => Alert.fromJson(alert as Map<String, dynamic>))
            .toList();
      } else if (response is Map && response['alerts'] is List) {
        return (response['alerts'] as List)
            .map((alert) => Alert.fromJson(alert as Map<String, dynamic>))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      print('Erreur lors de la récupération des alertes de l\'enfant: $e');
      return [];
    }
  }

  /// Récupère une alerte spécifique
  /// [alertId] - ID de l'alerte
  Future<Alert?> getAlertById(String alertId) async {
    try {
      final response = await _apiService.get('/alerts/$alertId');
      if (response != null) {
        return Alert.fromJson(response as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Erreur lors de la récupération de l\'alerte: $e');
      return null;
    }
  }

  /// Marque une alerte comme lue
  /// [alertId] - ID de l'alerte
  Future<bool> markAsRead(String alertId) async {
    try {
      await _apiService.put(
        '/alerts/$alertId',
        data: {'isRead': true},
      );
      return true;
    } catch (e) {
      print('Erreur lors du marquage de l\'alerte: $e');
      return false;
    }
  }

  /// Marque plusieurs alertes comme lues
  /// [alertIds] - Liste des IDs d'alertes
  Future<bool> markMultipleAsRead(List<String> alertIds) async {
    try {
      await _apiService.post(
        '/alerts/mark-read',
        data: {'alertIds': alertIds},
      );
      return true;
    } catch (e) {
      print('Erreur lors du marquage des alertes: $e');
      return false;
    }
  }

  /// Marque une alerte comme résolue
  /// [alertId] - ID de l'alerte
  Future<bool> markAsResolved(String alertId) async {
    try {
      await _apiService.put(
        '/alerts/$alertId',
        data: {'isResolved': true},
      );
      return true;
    } catch (e) {
      print('Erreur lors de la résolution de l\'alerte: $e');
      return false;
    }
  }

  /// Supprime une alerte
  /// [alertId] - ID de l'alerte
  Future<bool> deleteAlert(String alertId) async {
    try {
      await _apiService.delete('/alerts/$alertId');
      return true;
    } catch (e) {
      print('Erreur lors de la suppression de l\'alerte: $e');
      return false;
    }
  }

  /// Récupère les alertes filtrées par sévérité
  /// [severity] - Sévérité (LOW, MEDIUM, HIGH)
  Future<List<Alert>> getAlertsBySeverity(String severity) async {
    try {
      final response = await _apiService.get(
        '/alerts',
        queryParameters: {'severity': severity},
      );

      if (response is List) {
        return response
            .map((alert) => Alert.fromJson(alert as Map<String, dynamic>))
            .toList();
      } else if (response is Map && response['alerts'] is List) {
        return (response['alerts'] as List)
            .map((alert) => Alert.fromJson(alert as Map<String, dynamic>))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      print('Erreur lors de la récupération des alertes: $e');
      return [];
    }
  }

  /// Récupère les alertes d'une période spécifique
  /// [startDate] - Date de début (format YYYY-MM-DD)
  /// [endDate] - Date de fin (format YYYY-MM-DD)
  Future<List<Alert>> getAlertsByDateRange(String startDate, String endDate) async {
    try {
      final response = await _apiService.get(
        '/alerts',
        queryParameters: {
          'startDate': startDate,
          'endDate': endDate,
        },
      );

      if (response is List) {
        return response
            .map((alert) => Alert.fromJson(alert as Map<String, dynamic>))
            .toList();
      } else if (response is Map && response['alerts'] is List) {
        return (response['alerts'] as List)
            .map((alert) => Alert.fromJson(alert as Map<String, dynamic>))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      print('Erreur lors de la récupération des alertes: $e');
      return [];
    }
  }

  /// Archive une alerte (la marque comme lue et résolue)
  /// [alertId] - ID de l'alerte
  Future<bool> archiveAlert(String alertId) async {
    try {
      await _apiService.put(
        '/alerts/$alertId',
        data: {
          'isRead': true,
          'isResolved': true,
        },
      );
      return true;
    } catch (e) {
      print('Erreur lors de l\'archivage de l\'alerte: $e');
      return false;
    }
  }

  /// Récupère les alertes archivées
  Future<List<Alert>> getArchivedAlerts() async {
    try {
      final response = await _apiService.get(
        '/alerts',
        queryParameters: {
          'isRead': true,
          'isResolved': true,
        },
      );

      if (response is List) {
        return response
            .map((alert) => Alert.fromJson(alert as Map<String, dynamic>))
            .toList();
      } else if (response is Map && response['alerts'] is List) {
        return (response['alerts'] as List)
            .map((alert) => Alert.fromJson(alert as Map<String, dynamic>))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      print('Erreur lors de la récupération des alertes archivées: $e');
      return [];
    }
  }
}
