import 'package:json_annotation/json_annotation.dart';

part 'report.g.dart';

/// Modèle représentant les statistiques d'une catégorie
@JsonSerializable()
class CategoryStats {
  /// Nom de la catégorie (Social Media, Gaming, Education, etc.)
  final String categoryName;

  /// Nombre de visites/utilisations
  @JsonKey(defaultValue: 0)
  final int visitCount;

  /// Temps passé en minutes
  @JsonKey(defaultValue: 0)
  final int timeSpentMinutes;

  /// Pourcentage du temps total
  @JsonKey(defaultValue: 0)
  final double percentage;

  CategoryStats({
    required this.categoryName,
    this.visitCount = 0,
    this.timeSpentMinutes = 0,
    this.percentage = 0,
  });

  factory CategoryStats.fromJson(Map<String, dynamic> json) =>
      _$CategoryStatsFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryStatsToJson(this);

  CategoryStats copyWith({
    String? categoryName,
    int? visitCount,
    int? timeSpentMinutes,
    double? percentage,
  }) {
    return CategoryStats(
      categoryName: categoryName ?? this.categoryName,
      visitCount: visitCount ?? this.visitCount,
      timeSpentMinutes: timeSpentMinutes ?? this.timeSpentMinutes,
      percentage: percentage ?? this.percentage,
    );
  }
}

/// Modèle représentant les statistiques d'une journée
@JsonSerializable()
class DailyStats {
  /// Date de la journée (format YYYY-MM-DD)
  final String date;

  /// Temps d'écran total en minutes
  @JsonKey(defaultValue: 0)
  final int totalScreenTime;

  /// Nombre de sites visités
  @JsonKey(defaultValue: 0)
  final int websitesVisited;

  /// Nombre de sites bloqués
  @JsonKey(defaultValue: 0)
  final int blockedWebsites;

  /// Nombre d'alertes générées
  @JsonKey(defaultValue: 0)
  final int alertsGenerated;

  /// Liste des catégories utilisées
  @JsonKey(defaultValue: [])
  final List<CategoryStats> categoryBreakdown;

  /// Top 5 domaines visités
  @JsonKey(defaultValue: [])
  final List<String> topDomains;

  DailyStats({
    required this.date,
    this.totalScreenTime = 0,
    this.websitesVisited = 0,
    this.blockedWebsites = 0,
    this.alertsGenerated = 0,
    this.categoryBreakdown = const [],
    this.topDomains = const [],
  });

  factory DailyStats.fromJson(Map<String, dynamic> json) =>
      _$DailyStatsFromJson(json);

  Map<String, dynamic> toJson() => _$DailyStatsToJson(this);

  DailyStats copyWith({
    String? date,
    int? totalScreenTime,
    int? websitesVisited,
    int? blockedWebsites,
    int? alertsGenerated,
    List<CategoryStats>? categoryBreakdown,
    List<String>? topDomains,
  }) {
    return DailyStats(
      date: date ?? this.date,
      totalScreenTime: totalScreenTime ?? this.totalScreenTime,
      websitesVisited: websitesVisited ?? this.websitesVisited,
      blockedWebsites: blockedWebsites ?? this.blockedWebsites,
      alertsGenerated: alertsGenerated ?? this.alertsGenerated,
      categoryBreakdown: categoryBreakdown ?? this.categoryBreakdown,
      topDomains: topDomains ?? this.topDomains,
    );
  }
}

/// Modèle représentant un rapport hebdomadaire
@JsonSerializable()
class WeeklyReport {
  /// Identifiant de l'enfant
  final String childId;

  /// Nom de l'enfant
  final String childName;

  /// Semaine du rapport (format YYYY-W)
  final String week;

  /// Temps d'écran total pour la semaine en minutes
  @JsonKey(defaultValue: 0)
  final int totalScreenTime;

  /// Temps d'écran moyen par jour
  @JsonKey(defaultValue: 0)
  final int averageScreenTime;

  /// Nombre total de sites visités
  @JsonKey(defaultValue: 0)
  final int totalWebsitesVisited;

  /// Nombre total de sites bloqués
  @JsonKey(defaultValue: 0)
  final int totalBlockedWebsites;

  /// Nombre total d'alertes
  @JsonKey(defaultValue: 0)
  final int totalAlerts;

  /// Statistiques par jour
  @JsonKey(defaultValue: [])
  final List<DailyStats> dailyStats;

  /// Répartition par catégorie pour toute la semaine
  @JsonKey(defaultValue: [])
  final List<CategoryStats> categoryBreakdown;

  /// Classement par catégorie (plus utilisée en premier)
  @JsonKey(defaultValue: [])
  final List<String> topCategories;

  /// Nombre d'heures de sommeil recommandées vs utilisées
  @JsonKey(defaultValue: 0)
  final int recommendedScreenTime;

  /// Statut du rapport (complète, partielle, etc.)
  @JsonKey(defaultValue: 'COMPLETE')
  final String status;

  /// Date de génération du rapport
  final String generatedAt;

  WeeklyReport({
    required this.childId,
    required this.childName,
    required this.week,
    this.totalScreenTime = 0,
    this.averageScreenTime = 0,
    this.totalWebsitesVisited = 0,
    this.totalBlockedWebsites = 0,
    this.totalAlerts = 0,
    this.dailyStats = const [],
    this.categoryBreakdown = const [],
    this.topCategories = const [],
    this.recommendedScreenTime = 0,
    this.status = 'COMPLETE',
    required this.generatedAt,
  });

  factory WeeklyReport.fromJson(Map<String, dynamic> json) =>
      _$WeeklyReportFromJson(json);

  Map<String, dynamic> toJson() => _$WeeklyReportToJson(this);

  /// Obtient le pourcentage de conformité avec le temps recommandé
  double getCompliancePercentage() {
    if (recommendedScreenTime == 0) return 100;
    return ((recommendedScreenTime - totalScreenTime) / recommendedScreenTime) * 100;
  }

  /// Détermine si la semaine a dépassé les limites recommandées
  bool isExceedingLimits() {
    return totalScreenTime > recommendedScreenTime;
  }

  WeeklyReport copyWith({
    String? childId,
    String? childName,
    String? week,
    int? totalScreenTime,
    int? averageScreenTime,
    int? totalWebsitesVisited,
    int? totalBlockedWebsites,
    int? totalAlerts,
    List<DailyStats>? dailyStats,
    List<CategoryStats>? categoryBreakdown,
    List<String>? topCategories,
    int? recommendedScreenTime,
    String? status,
    String? generatedAt,
  }) {
    return WeeklyReport(
      childId: childId ?? this.childId,
      childName: childName ?? this.childName,
      week: week ?? this.week,
      totalScreenTime: totalScreenTime ?? this.totalScreenTime,
      averageScreenTime: averageScreenTime ?? this.averageScreenTime,
      totalWebsitesVisited: totalWebsitesVisited ?? this.totalWebsitesVisited,
      totalBlockedWebsites: totalBlockedWebsites ?? this.totalBlockedWebsites,
      totalAlerts: totalAlerts ?? this.totalAlerts,
      dailyStats: dailyStats ?? this.dailyStats,
      categoryBreakdown: categoryBreakdown ?? this.categoryBreakdown,
      topCategories: topCategories ?? this.topCategories,
      recommendedScreenTime: recommendedScreenTime ?? this.recommendedScreenTime,
      status: status ?? this.status,
      generatedAt: generatedAt ?? this.generatedAt,
    );
  }

  @override
  String toString() => 'WeeklyReport(childId: $childId, week: $week)';
}
