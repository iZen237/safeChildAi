import 'package:flutter/material.dart';
import 'package:safechild_ai/models/alert.dart';
import 'package:safechild_ai/services/alert_service.dart';

/// Provider ChangeNotifier pour gérer les alertes
class AlertProvider extends ChangeNotifier {
  final AlertService _alertService = AlertService();

  // État privé
  List<Alert> _alerts = [];
  List<Alert> _unreadAlerts = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _filterType = 'ALL'; // ALL, UNREAD, BY_CHILD

  // Getters publics
  List<Alert> get alerts => _alerts;
  List<Alert> get unreadAlerts => _unreadAlerts;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  int get unreadCount => _unreadAlerts.length;
  String get filterType => _filterType;

  /// Récupère toutes les alertes
  /// [limit] - Nombre maximum d'alertes
  Future<void> fetchAlerts({int limit = 50}) async {
    _isLoading = true;
    _errorMessage = null;
    _filterType = 'ALL';
    notifyListeners();

    try {
      _alerts = await _alertService.getAlerts(limit: limit);
      await _countUnread();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Erreur lors du chargement: $e';
      _alerts = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Récupère les alertes non lues
  Future<void> fetchUnreadAlerts() async {
    _isLoading = true;
    _errorMessage = null;
    _filterType = 'UNREAD';
    notifyListeners();

    try {
      _unreadAlerts = await _alertService.getUnreadAlerts();
      _alerts = _unreadAlerts;
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Erreur lors du chargement: $e';
      _unreadAlerts = [];
      _alerts = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Récupère les alertes pour un enfant spécifique
  /// [childId] - ID de l'enfant
  Future<void> fetchAlertsByChild(String childId) async {
    _isLoading = true;
    _errorMessage = null;
    _filterType = childId; // Utilise l'ID comme filtre
    notifyListeners();

    try {
      _alerts = await _alertService.getAlertsByChild(childId);
      await _countUnread();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Erreur lors du chargement: $e';
      _alerts = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Marque une alerte comme lue
  /// [alertId] - ID de l'alerte
  Future<bool> markAsRead(String alertId) async {
    try {
      final success = await _alertService.markAsRead(alertId);
      if (success) {
        // Mettre à jour la liste locale
        final index = _alerts.indexWhere((a) => a.id == alertId);
        if (index != -1) {
          _alerts[index] = _alerts[index].copyWith(isRead: true);
        }
        _unreadAlerts.removeWhere((a) => a.id == alertId);
        notifyListeners();
      }
      return success;
    } catch (e) {
      _errorMessage = 'Erreur: $e';
      notifyListeners();
      return false;
    }
  }

  /// Marque plusieurs alertes comme lues
  /// [alertIds] - Liste des IDs d'alertes
  Future<bool> markMultipleAsRead(List<String> alertIds) async {
    try {
      final success = await _alertService.markMultipleAsRead(alertIds);
      if (success) {
        for (final id in alertIds) {
          final index = _alerts.indexWhere((a) => a.id == id);
          if (index != -1) {
            _alerts[index] = _alerts[index].copyWith(isRead: true);
          }
        }
        _unreadAlerts.removeWhere((a) => alertIds.contains(a.id));
        notifyListeners();
      }
      return success;
    } catch (e) {
      _errorMessage = 'Erreur: $e';
      notifyListeners();
      return false;
    }
  }

  /// Marque une alerte comme résolue
  /// [alertId] - ID de l'alerte
  Future<bool> markAsResolved(String alertId) async {
    try {
      final success = await _alertService.markAsResolved(alertId);
      if (success) {
        final index = _alerts.indexWhere((a) => a.id == alertId);
        if (index != -1) {
          _alerts[index] = _alerts[index].copyWith(isResolved: true);
        }
        notifyListeners();
      }
      return success;
    } catch (e) {
      _errorMessage = 'Erreur: $e';
      notifyListeners();
      return false;
    }
  }

  /// Supprime une alerte
  /// [alertId] - ID de l'alerte
  Future<bool> deleteAlert(String alertId) async {
    try {
      final success = await _alertService.deleteAlert(alertId);
      if (success) {
        _alerts.removeWhere((a) => a.id == alertId);
        _unreadAlerts.removeWhere((a) => a.id == alertId);
        notifyListeners();
      }
      return success;
    } catch (e) {
      _errorMessage = 'Erreur: $e';
      notifyListeners();
      return false;
    }
  }

  /// Récupère les alertes filtrées par sévérité
  /// [severity] - Sévérité (LOW, MEDIUM, HIGH)
  Future<void> fetchAlertsBySeverity(String severity) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _alerts = await _alertService.getAlertsBySeverity(severity);
      await _countUnread();
    } catch (e) {
      _errorMessage = 'Erreur: $e';
      _alerts = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Récupère les alertes d'une période spécifique
  /// [startDate] - Date de début (YYYY-MM-DD)
  /// [endDate] - Date de fin (YYYY-MM-DD)
  Future<void> fetchAlertsByDateRange(String startDate, String endDate) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _alerts = await _alertService.getAlertsByDateRange(startDate, endDate);
      await _countUnread();
    } catch (e) {
      _errorMessage = 'Erreur: $e';
      _alerts = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Archive une alerte
  /// [alertId] - ID de l'alerte
  Future<bool> archiveAlert(String alertId) async {
    try {
      final success = await _alertService.archiveAlert(alertId);
      if (success) {
        final index = _alerts.indexWhere((a) => a.id == alertId);
        if (index != -1) {
          _alerts[index] = _alerts[index].copyWith(
            isRead: true,
            isResolved: true,
          );
        }
        _unreadAlerts.removeWhere((a) => a.id == alertId);
        notifyListeners();
      }
      return success;
    } catch (e) {
      _errorMessage = 'Erreur: $e';
      notifyListeners();
      return false;
    }
  }

  /// Compte le nombre d'alertes non lues
  Future<void> _countUnread() async {
    try {
      _unreadAlerts = _alerts.where((a) => !a.isRead).toList();
    } catch (e) {
      print('Erreur lors du comptage: $e');
    }
  }

  /// Actualise les alertes
  Future<void> refresh() async {
    if (_filterType == 'ALL') {
      await fetchAlerts();
    } else if (_filterType == 'UNREAD') {
      await fetchUnreadAlerts();
    } else {
      // C'est un childId
      await fetchAlertsByChild(_filterType);
    }
  }

  /// Efface les erreurs
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    super.dispose();
  }
}
