import 'package:safechild_ai/models/child.dart';
import 'package:safechild_ai/services/api_service.dart';

/// Service pour gérer les enfants dans SafeChild AI
class ChildrenService {
  final ApiService _apiService = ApiService();

  /// Instance unique du service (Singleton)
  static final ChildrenService _instance = ChildrenService._internal();

  factory ChildrenService() {
    return _instance;
  }

  ChildrenService._internal();

  /// Récupère la liste de tous les enfants de l'utilisateur connecté
  /// Retourne une liste de [Child]
  Future<List<Child>> getChildren() async {
    try {
      final response = await _apiService.get('/children');

      if (response is List) {
        return response
            .map((child) => Child.fromJson(child as Map<String, dynamic>))
            .toList();
      } else if (response is Map && response['children'] is List) {
        return (response['children'] as List)
            .map((child) => Child.fromJson(child as Map<String, dynamic>))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      print('Erreur lors de la récupération des enfants: $e');
      return [];
    }
  }

  /// Récupère les détails d'un enfant spécifique
  /// [childId] - ID de l'enfant
  Future<Child?> getChildById(String childId) async {
    try {
      final response = await _apiService.get('/children/$childId');
      if (response != null) {
        return Child.fromJson(response as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Erreur lors de la récupération de l\'enfant: $e');
      return null;
    }
  }

  /// Ajoute un nouvel enfant
  /// [child] - Objet Child avec les informations de l'enfant
  /// Retourne l'enfant créé avec l'ID assigné par le serveur
  Future<Child?> addChild(Child child) async {
    try {
      final response = await _apiService.post(
        '/children',
        data: child.toJson(),
      );
      if (response != null) {
        return Child.fromJson(response as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Erreur lors de l\'ajout de l\'enfant: $e');
      return null;
    }
  }

  /// Met à jour les informations d'un enfant
  /// [child] - Objet Child avec les informations mises à jour
  /// Retourne l'enfant mis à jour
  Future<Child?> updateChild(Child child) async {
    try {
      final response = await _apiService.put(
        '/children/${child.id}',
        data: child.toJson(),
      );
      if (response != null) {
        return Child.fromJson(response as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Erreur lors de la mise à jour de l\'enfant: $e');
      return null;
    }
  }

  /// Supprime un enfant
  /// [childId] - ID de l'enfant à supprimer
  Future<bool> deleteChild(String childId) async {
    try {
      await _apiService.delete('/children/$childId');
      return true;
    } catch (e) {
      print('Erreur lors de la suppression de l\'enfant: $e');
      return false;
    }
  }

  /// Récupère les statistiques d'un enfant (temps écran, sites, etc.)
  /// [childId] - ID de l'enfant
  /// Retourne une map contenant les statistiques
  Future<Map<String, dynamic>?> getChildStats(String childId) async {
    try {
      final response = await _apiService.get('/children/$childId/stats');
      if (response is Map) {
        return response as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      print('Erreur lors de la récupération des stats: $e');
      return null;
    }
  }

  /// Met à jour la limite de temps d'écran quotidien
  /// [childId] - ID de l'enfant
  /// [limitMinutes] - Nouvelle limite en minutes
  Future<bool> updateScreenTimeLimit(String childId, int limitMinutes) async {
    try {
      await _apiService.put(
        '/children/$childId/screen-time-limit',
        data: {'dailyScreenTimeLimit': limitMinutes},
      );
      return true;
    } catch (e) {
      print('Erreur lors de la mise à jour de la limite: $e');
      return false;
    }
  }

  /// Ajoute un site web à la liste de blocage
  /// [childId] - ID de l'enfant
  /// [website] - URL du site à bloquer
  Future<bool> blockWebsite(String childId, String website) async {
    try {
      await _apiService.post(
        '/children/$childId/blocked-websites',
        data: {'website': website},
      );
      return true;
    } catch (e) {
      print('Erreur lors du blocage du site: $e');
      return false;
    }
  }

  /// Retire un site de la liste de blocage
  /// [childId] - ID de l'enfant
  /// [website] - URL du site à débloquer
  Future<bool> unblockWebsite(String childId, String website) async {
    try {
      await _apiService.delete(
        '/children/$childId/blocked-websites',
        queryParameters: {'website': website},
      );
      return true;
    } catch (e) {
      print('Erreur lors du déblocage du site: $e');
      return false;
    }
  }

  /// Ajoute une application à la liste de blocage
  /// [childId] - ID de l'enfant
  /// [appName] - Nom de l'application à bloquer
  Future<bool> blockApp(String childId, String appName) async {
    try {
      await _apiService.post(
        '/children/$childId/blocked-apps',
        data: {'appName': appName},
      );
      return true;
    } catch (e) {
      print('Erreur lors du blocage de l\'app: $e');
      return false;
    }
  }

  /// Retire une application de la liste de blocage
  /// [childId] - ID de l'enfant
  /// [appName] - Nom de l'application à débloquer
  Future<bool> unblockApp(String childId, String appName) async {
    try {
      await _apiService.delete(
        '/children/$childId/blocked-apps',
        queryParameters: {'appName': appName},
      );
      return true;
    } catch (e) {
      print('Erreur lors du déblocage de l\'app: $e');
      return false;
    }
  }

  /// Récupère les sites visités par un enfant aujourd'hui
  /// [childId] - ID de l'enfant
  Future<List<String>> getTodayVisitedWebsites(String childId) async {
    try {
      final response = await _apiService.get(
        '/children/$childId/visited-websites',
        queryParameters: {'period': 'today'},
      );
      if (response is List) {
        return response.cast<String>();
      }
      return [];
    } catch (e) {
      print('Erreur lors de la récupération des sites visités: $e');
      return [];
    }
  }

  /// Modifie le niveau de restriction d'un enfant
  /// [childId] - ID de l'enfant
  /// [restrictionLevel] - Nouveau niveau (STRICT, MODERATE, LIGHT)
  Future<bool> updateRestrictionLevel(
      String childId, String restrictionLevel) async {
    try {
      await _apiService.put(
        '/children/$childId/restriction-level',
        data: {'restrictionLevel': restrictionLevel},
      );
      return true;
    } catch (e) {
      print('Erreur lors de la mise à jour du niveau: $e');
      return false;
    }
  }
}
