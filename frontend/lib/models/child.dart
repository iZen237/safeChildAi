import 'package:json_annotation/json_annotation.dart';

part 'child.g.dart';

/// Énumération pour le niveau de restriction
enum RestrictionLevel {
  @JsonValue('STRICT')
  strict,
  @JsonValue('MODERATE')
  moderate,
  @JsonValue('LIGHT')
  light,
}

/// Modèle représentant un enfant suivi dans SafeChild AI
@JsonSerializable()
class Child {
  /// Identifiant unique de l'enfant
  final String id;

  /// Nom de l'enfant
  final String name;

  /// Âge de l'enfant
  final int age;

  /// Identifiant de l'appareil de l'enfant
  final String deviceId;

  /// Limite de temps d'écran quotidien en minutes
  @JsonKey(defaultValue: 180)
  final int dailyScreenTimeLimit;

  /// Temps d'écran utilisé aujourd'hui en minutes
  @JsonKey(defaultValue: 0)
  final int screenTimeUsedToday;

  /// Indique si l'enfant est actuellement en ligne
  @JsonKey(defaultValue: false)
  final bool isOnline;

  /// URL de la photo de profil de l'enfant
  @JsonKey(defaultValue: '')
  final String? profilePhotoUrl;

  /// Niveau de restriction appliqué
  @JsonKey(defaultValue: 'MODERATE')
  final String restrictionLevel;

  /// Sites bloqués pour cet enfant
  @JsonKey(defaultValue: [])
  final List<String> blockedWebsites;

  /// Applications bloquées
  @JsonKey(defaultValue: [])
  final List<String> blockedApps;

  /// Indique si l'enfant est actif
  @JsonKey(defaultValue: true)
  final bool isActive;

  /// Date de création
  @JsonKey(defaultValue: '')
  final String? createdAt;

  /// Date de dernière mise à jour
  @JsonKey(defaultValue: '')
  final String? updatedAt;

  /// Identifiant du parent propriétaire
  final String parentId;

  Child({
    required this.id,
    required this.name,
    required this.age,
    required this.deviceId,
    this.dailyScreenTimeLimit = 180,
    this.screenTimeUsedToday = 0,
    this.isOnline = false,
    this.profilePhotoUrl,
    this.restrictionLevel = 'MODERATE',
    this.blockedWebsites = const [],
    this.blockedApps = const [],
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
    required this.parentId,
  });

  /// Crée une instance Child à partir d'une map JSON
  factory Child.fromJson(Map<String, dynamic> json) => _$ChildFromJson(json);

  /// Convertit l'instance Child en map JSON
  Map<String, dynamic> toJson() => _$ChildToJson(this);

  /// Obtient le temps d'écran restant en minutes
  int getRemainingScreenTime() {
    return (dailyScreenTimeLimit - screenTimeUsedToday).clamp(0, dailyScreenTimeLimit);
  }

  /// Obtient le pourcentage d'utilisation du temps d'écran
  double getScreenTimePercentage() {
    if (dailyScreenTimeLimit == 0) return 0;
    return (screenTimeUsedToday / dailyScreenTimeLimit).clamp(0, 1);
  }

  /// Vérifie si la limite de temps d'écran est dépassée
  bool isScreenTimeLimitExceeded() {
    return screenTimeUsedToday >= dailyScreenTimeLimit;
  }

  /// Crée une copie de l'enfant avec des modifications optionnelles
  Child copyWith({
    String? id,
    String? name,
    int? age,
    String? deviceId,
    int? dailyScreenTimeLimit,
    int? screenTimeUsedToday,
    bool? isOnline,
    String? profilePhotoUrl,
    String? restrictionLevel,
    List<String>? blockedWebsites,
    List<String>? blockedApps,
    bool? isActive,
    String? createdAt,
    String? updatedAt,
    String? parentId,
  }) {
    return Child(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      deviceId: deviceId ?? this.deviceId,
      dailyScreenTimeLimit: dailyScreenTimeLimit ?? this.dailyScreenTimeLimit,
      screenTimeUsedToday: screenTimeUsedToday ?? this.screenTimeUsedToday,
      isOnline: isOnline ?? this.isOnline,
      profilePhotoUrl: profilePhotoUrl ?? this.profilePhotoUrl,
      restrictionLevel: restrictionLevel ?? this.restrictionLevel,
      blockedWebsites: blockedWebsites ?? this.blockedWebsites,
      blockedApps: blockedApps ?? this.blockedApps,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      parentId: parentId ?? this.parentId,
    );
  }

  @override
  String toString() => 'Child(id: $id, name: $name, age: $age, deviceId: $deviceId)';
}
