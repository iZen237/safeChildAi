import 'package:safechild_ai/models/report.dart';
import 'package:safechild_ai/services/api_service.dart';

/// Service pour gérer les rapports dans SafeChild AI
class ReportService {
  final ApiService _apiService = ApiService();

  /// Instance unique du service (Singleton)
  static final ReportService _instance = ReportService._internal();

  factory ReportService() {
    return _instance;
  }

  ReportService._internal();

  /// Récupère le rapport hebdomadaire d'un enfant
  /// [childId] - ID de l'enfant
  /// [week] - Semaine au format YYYY-W (optionnel, par défaut semaine actuelle)
  Future<WeeklyReport?> getWeeklyReport(
    String childId, {
    String? week,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (week != null) queryParams['week'] = week;

      final response = await _apiService.get(
        '/reports/$childId/weekly',
        queryParameters: queryParams,
      );

      if (response != null) {
        return WeeklyReport.fromJson(response as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Erreur lors de la récupération du rapport hebdomadaire: $e');
      return null;
    }
  }

  /// Récupère les statistiques quotidiennes d'un enfant
  /// [childId] - ID de l'enfant
  /// [date] - Date au format YYYY-MM-DD (optionnel, par défaut aujourd'hui)
  Future<DailyStats?> getDailyStats(
    String childId, {
    String? date,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (date != null) queryParams['date'] = date;

      final response = await _apiService.get(
        '/reports/$childId/daily',
        queryParameters: queryParams,
      );

      if (response != null) {
        return DailyStats.fromJson(response as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Erreur lors de la récupération des stats quotidiennes: $e');
      return null;
    }
  }

  /// Récupère un résumé pour tous les enfants
  /// Retourne une map contenant les statistiques agrégées
  Future<Map<String, dynamic>?> getSummary() async {
    try {
      final response = await _apiService.get('/reports/summary');
      if (response is Map) {
        return response as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      print('Erreur lors de la récupération du résumé: $e');
      return null;
    }
  }

  /// Récupère le résumé pour un enfant spécifique
  /// [childId] - ID de l'enfant
  Future<Map<String, dynamic>?> getChildSummary(String childId) async {
    try {
      final response = await _apiService.get('/reports/$childId/summary');
      if (response is Map) {
        return response as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      print('Erreur lors de la récupération du résumé de l\'enfant: $e');
      return null;
    }
  }

  /// Récupère les rapports pour une période spécifique
  /// [childId] - ID de l'enfant
  /// [startDate] - Date de début (format YYYY-MM-DD)
  /// [endDate] - Date de fin (format YYYY-MM-DD)
  Future<List<DailyStats>> getReportsByDateRange(
    String childId,
    String startDate,
    String endDate,
  ) async {
    try {
      final response = await _apiService.get(
        '/reports/$childId/range',
        queryParameters: {
          'startDate': startDate,
          'endDate': endDate,
        },
      );

      if (response is List) {
        return response
            .map((stat) => DailyStats.fromJson(stat as Map<String, dynamic>))
            .toList();
      } else if (response is Map && response['data'] is List) {
        return (response['data'] as List)
            .map((stat) => DailyStats.fromJson(stat as Map<String, dynamic>))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      print('Erreur lors de la récupération des rapports: $e');
      return [];
    }
  }

  /// Récupère les statistiques de temps d'écran pour la semaine
  /// [childId] - ID de l'enfant
  Future<List<Map<String, dynamic>>> getScreenTimeStats(String childId) async {
    try {
      final response = await _apiService.get(
        '/reports/$childId/screen-time',
      );

      if (response is List) {
        return response.cast<Map<String, dynamic>>();
      } else if (response is Map && response['data'] is List) {
        return (response['data'] as List).cast<Map<String, dynamic>>();
      } else {
        return [];
      }
    } catch (e) {
      print('Erreur lors de la récupération des stats temps d\'écran: $e');
      return [];
    }
  }

  /// Récupère la répartition par catégorie
  /// [childId] - ID de l'enfant
  /// [period] - Période (today, week, month)
  Future<List<CategoryStats>> getCategoryBreakdown(
    String childId, {
    String period = 'week',
  }) async {
    try {
      final response = await _apiService.get(
        '/reports/$childId/categories',
        queryParameters: {'period': period},
      );

      if (response is List) {
        return response
            .map((cat) => CategoryStats.fromJson(cat as Map<String, dynamic>))
            .toList();
      } else if (response is Map && response['categories'] is List) {
        return (response['categories'] as List)
            .map((cat) => CategoryStats.fromJson(cat as Map<String, dynamic>))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      print('Erreur lors de la récupération de la répartition: $e');
      return [];
    }
  }

  /// Récupère les top domaines visités
  /// [childId] - ID de l'enfant
  /// [limit] - Nombre maximum de domaines (par défaut 5)
  Future<List<String>> getTopDomains(String childId, {int limit = 5}) async {
    try {
      final response = await _apiService.get(
        '/reports/$childId/top-domains',
        queryParameters: {'limit': limit},
      );

      if (response is List) {
        return response.cast<String>();
      } else if (response is Map && response['domains'] is List) {
        return (response['domains'] as List).cast<String>();
      } else {
        return [];
      }
    } catch (e) {
      print('Erreur lors de la récupération des top domaines: $e');
      return [];
    }
  }

  /// Exporte un rapport en PDF
  /// [childId] - ID de l'enfant
  /// [format] - Format d'export (pdf, excel, csv)
  /// [period] - Période (week, month)
  Future<bool> exportReport(
    String childId, {
    String format = 'pdf',
    String period = 'week',
  }) async {
    try {
      await _apiService.post(
        '/reports/$childId/export',
        data: {
          'format': format,
          'period': period,
        },
      );
      return true;
    } catch (e) {
      print('Erreur lors de l\'export du rapport: $e');
      return false;
    }
  }

  /// Récupère les statistiques comparatives
  /// Retourne une map contenant les données de comparaison
  Future<Map<String, dynamic>?> getComparativeStats() async {
    try {
      final response = await _apiService.get('/reports/comparative');
      if (response is Map) {
        return response as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      print('Erreur lors de la récupération des stats comparatives: $e');
      return null;
    }
  }

  /// Récupère les tendances sur une période
  /// [childId] - ID de l'enfant
  /// [days] - Nombre de jours à analyser (par défaut 30)
  Future<List<Map<String, dynamic>>> getTrends(
    String childId, {
    int days = 30,
  }) async {
    try {
      final response = await _apiService.get(
        '/reports/$childId/trends',
        queryParameters: {'days': days},
      );

      if (response is List) {
        return response.cast<Map<String, dynamic>>();
      } else if (response is Map && response['trends'] is List) {
        return (response['trends'] as List).cast<Map<String, dynamic>>();
      } else {
        return [];
      }
    } catch (e) {
      print('Erreur lors de la récupération des tendances: $e');
      return [];
    }
  }

  /// Génère des recommandations basées sur les données
  /// [childId] - ID de l'enfant
  Future<List<String>> getRecommendations(String childId) async {
    try {
      final response = await _apiService.get(
        '/reports/$childId/recommendations',
      );

      if (response is List) {
        return response.cast<String>();
      } else if (response is Map && response['recommendations'] is List) {
        return (response['recommendations'] as List).cast<String>();
      } else {
        return [];
      }
    } catch (e) {
      print('Erreur lors de la récupération des recommandations: $e');
      return [];
    }
  }
}
