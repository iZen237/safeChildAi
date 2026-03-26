import 'package:flutter/material.dart';
import 'package:safechild_ai/models/child.dart';
import 'package:safechild_ai/services/children_service.dart';

/// Provider ChangeNotifier pour gérer la liste des enfants
class ChildrenProvider extends ChangeNotifier {
  final ChildrenService _childrenService = ChildrenService();

  // État privé
  List<Child> _children = [];
  bool _isLoading = false;
  String? _errorMessage;
  Child? _selectedChild;

  // Getters publics
  List<Child> get children => _children;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  Child? get selectedChild => _selectedChild;
  int get childrenCount => _children.length;

  /// Récupère la liste de tous les enfants
  Future<void> fetchChildren() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _children = await _childrenService.getChildren();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Erreur lors du chargement des enfants: $e';
      _children = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Récupère un enfant par son ID
  /// [childId] - ID de l'enfant
  Future<Child?> getChildById(String childId) async {
    try {
      final child = await _childrenService.getChildById(childId);
      if (child != null) {
        _selectedChild = child;
        notifyListeners();
      }
      return child;
    } catch (e) {
      _errorMessage = 'Erreur lors de la récupération: $e';
      notifyListeners();
      return null;
    }
  }

  /// Ajoute un nouvel enfant
  /// [child] - Objet Child avec les informations
  Future<bool> addChild(Child child) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final newChild = await _childrenService.addChild(child);
      if (newChild != null) {
        _children.add(newChild);
        _errorMessage = null;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = 'Erreur lors de l\'ajout: $e';
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Met à jour un enfant
  /// [child] - Objet Child avec les informations mises à jour
  Future<bool> updateChild(Child child) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final updatedChild = await _childrenService.updateChild(child);
      if (updatedChild != null) {
        final index = _children.indexWhere((c) => c.id == child.id);
        if (index != -1) {
          _children[index] = updatedChild;
        }
        if (_selectedChild?.id == child.id) {
          _selectedChild = updatedChild;
        }
        _errorMessage = null;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = 'Erreur lors de la mise à jour: $e';
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Supprime un enfant
  /// [childId] - ID de l'enfant à supprimer
  Future<bool> deleteChild(String childId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final success = await _childrenService.deleteChild(childId);
      if (success) {
        _children.removeWhere((child) => child.id == childId);
        if (_selectedChild?.id == childId) {
          _selectedChild = null;
        }
        _errorMessage = null;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = 'Erreur lors de la suppression: $e';
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Récupère les statistiques d'un enfant
  /// [childId] - ID de l'enfant
  Future<Map<String, dynamic>?> getChildStats(String childId) async {
    try {
      return await _childrenService.getChildStats(childId);
    } catch (e) {
      _errorMessage = 'Erreur lors du chargement des stats: $e';
      notifyListeners();
      return null;
    }
  }

  /// Met à jour la limite de temps d'écran
  /// [childId] - ID de l'enfant
  /// [limitMinutes] - Nouvelle limite en minutes
  Future<bool> updateScreenTimeLimit(String childId, int limitMinutes) async {
    try {
      final success = await _childrenService.updateScreenTimeLimit(
        childId,
        limitMinutes,
      );
      if (success) {
        final index = _children.indexWhere((c) => c.id == childId);
        if (index != -1) {
          _children[index] = _children[index].copyWith(
            dailyScreenTimeLimit: limitMinutes,
          );
        }
        if (_selectedChild?.id == childId) {
          _selectedChild = _selectedChild!.copyWith(
            dailyScreenTimeLimit: limitMinutes,
          );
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

  /// Ajoute un site web à la liste de blocage
  /// [childId] - ID de l'enfant
  /// [website] - URL du site
  Future<bool> blockWebsite(String childId, String website) async {
    try {
      return await _childrenService.blockWebsite(childId, website);
    } catch (e) {
      _errorMessage = 'Erreur: $e';
      notifyListeners();
      return false;
    }
  }

  /// Retire un site de la liste de blocage
  /// [childId] - ID de l'enfant
  /// [website] - URL du site
  Future<bool> unblockWebsite(String childId, String website) async {
    try {
      return await _childrenService.unblockWebsite(childId, website);
    } catch (e) {
      _errorMessage = 'Erreur: $e';
      notifyListeners();
      return false;
    }
  }

  /// Ajoute une application à la liste de blocage
  Future<bool> blockApp(String childId, String appName) async {
    try {
      return await _childrenService.blockApp(childId, appName);
    } catch (e) {
      _errorMessage = 'Erreur: $e';
      notifyListeners();
      return false;
    }
  }

  /// Retire une application de la liste de blocage
  Future<bool> unblockApp(String childId, String appName) async {
    try {
      return await _childrenService.unblockApp(childId, appName);
    } catch (e) {
      _errorMessage = 'Erreur: $e';
      notifyListeners();
      return false;
    }
  }

  /// Récupère les sites visités aujourd'hui
  Future<List<String>> getTodayVisitedWebsites(String childId) async {
    try {
      return await _childrenService.getTodayVisitedWebsites(childId);
    } catch (e) {
      _errorMessage = 'Erreur: $e';
      notifyListeners();
      return [];
    }
  }

  /// Met à jour le niveau de restriction
  Future<bool> updateRestrictionLevel(
    String childId,
    String restrictionLevel,
  ) async {
    try {
      final success = await _childrenService.updateRestrictionLevel(
        childId,
        restrictionLevel,
      );
      if (success) {
        final index = _children.indexWhere((c) => c.id == childId);
        if (index != -1) {
          _children[index] = _children[index].copyWith(
            restrictionLevel: restrictionLevel,
          );
        }
        if (_selectedChild?.id == childId) {
          _selectedChild = _selectedChild!.copyWith(
            restrictionLevel: restrictionLevel,
          );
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

  /// Sélectionne un enfant
  /// [childId] - ID de l'enfant à sélectionner
  void selectChild(String childId) {
    _selectedChild = _children.firstWhere(
      (child) => child.id == childId,
      orElse: () => _children.first,
    );
    notifyListeners();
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
