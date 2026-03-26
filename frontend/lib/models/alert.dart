import 'package:json_annotation/json_annotation.dart';

part 'alert.g.dart';

/// Énumération pour les types d'alertes
enum AlertType {
  @JsonValue('INAPPROPRIATE_CONTENT')
  inappropriateContent,
  @JsonValue('EXCESSIVE_SCREEN_TIME')
  excessiveScreenTime,
  @JsonValue('DANGEROUS_WEBSITE')
  dangerousWebsite,
  @JsonValue('BULLYING_DETECTION')
  bullyingDetection,
  @JsonValue('LOCATION_ALERT')
  locationAlert,
  @JsonValue('DEVICE_LOW_BATTERY')
  deviceLowBattery,
}

/// Énumération pour les niveaux de sévérité
enum AlertSeverity {
  @JsonValue('LOW')
  low,
  @JsonValue('MEDIUM')
  medium,
  @JsonValue('HIGH')
  high,
}

/// Modèle représentant une alerte dans SafeChild AI
@JsonSerializable()
class Alert {
  /// Identifiant unique de l'alerte
  final String id;

  /// Type d'alerte
  @JsonKey(defaultValue: 'INAPPROPRIATE_CONTENT')
  final String type;

  /// Description de l'alerte
  final String description;

  /// Sévérité de l'alerte
  @JsonKey(defaultValue: 'MEDIUM')
  final String severity;

  /// Identifiant de l'enfant concerné
  final String childId;

  /// Nom de l'enfant pour affichage
  @JsonKey(defaultValue: '')
  final String? childName;

  /// Détails supplémentaires (URL visitée, app utilisée, etc.)
  @JsonKey(defaultValue: '')
  final String? details;

  /// Indique si l'alerte a été lue
  @JsonKey(defaultValue: false)
  final bool isRead;

  /// Indique si l'alerte a été résolu
  @JsonKey(defaultValue: false)
  final bool isResolved;

  /// Date et heure de création de l'alerte
  final String timestamp;

  /// Date et heure de lecture (null si non lue)
  @JsonKey(defaultValue: '')
  final String? readAt;

  /// Action recommandée pour le parent
  @JsonKey(defaultValue: '')
  final String? recommendedAction;

  Alert({
    required this.id,
    required this.type,
    required this.description,
    required this.severity,
    required this.childId,
    this.childName,
    this.details,
    this.isRead = false,
    this.isResolved = false,
    required this.timestamp,
    this.readAt,
    this.recommendedAction,
  });

  /// Crée une instance Alert à partir d'une map JSON
  factory Alert.fromJson(Map<String, dynamic> json) => _$AlertFromJson(json);

  /// Convertit l'instance Alert en map JSON
  Map<String, dynamic> toJson() => _$AlertToJson(this);

  /// Obtient la couleur associée au niveau de sévérité
  /// Retourne le code couleur en entier
  int getSeverityColor() {
    switch (severity.toUpperCase()) {
      case 'HIGH':
        return 0xFFD32F2F; // Red
      case 'MEDIUM':
        return 0xFFF57C00; // Orange (SafeChild accent)
      case 'LOW':
        return 0xFF1565C0; // Blue (SafeChild primary)
      default:
        return 0xFF757575; // Gray
    }
  }

  /// Obtient l'icône associée au type d'alerte
  String getAlertIcon() {
    switch (type.toUpperCase()) {
      case 'INAPPROPRIATE_CONTENT':
        return '⚠️';
      case 'EXCESSIVE_SCREEN_TIME':
        return '⏱️';
      case 'DANGEROUS_WEBSITE':
        return '🚨';
      case 'BULLYING_DETECTION':
        return '💔';
      case 'LOCATION_ALERT':
        return '📍';
      case 'DEVICE_LOW_BATTERY':
        return '🔋';
      default:
        return 'ℹ️';
    }
  }

  /// Obtient le label du type d'alerte en français
  String getTypeLabel() {
    switch (type.toUpperCase()) {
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

  /// Crée une copie de l'alerte avec des modifications optionnelles
  Alert copyWith({
    String? id,
    String? type,
    String? description,
    String? severity,
    String? childId,
    String? childName,
    String? details,
    bool? isRead,
    bool? isResolved,
    String? timestamp,
    String? readAt,
    String? recommendedAction,
  }) {
    return Alert(
      id: id ?? this.id,
      type: type ?? this.type,
      description: description ?? this.description,
      severity: severity ?? this.severity,
      childId: childId ?? this.childId,
      childName: childName ?? this.childName,
      details: details ?? this.details,
      isRead: isRead ?? this.isRead,
      isResolved: isResolved ?? this.isResolved,
      timestamp: timestamp ?? this.timestamp,
      readAt: readAt ?? this.readAt,
      recommendedAction: recommendedAction ?? this.recommendedAction,
    );
  }

  @override
  String toString() => 'Alert(id: $id, type: $type, childId: $childId, severity: $severity)';
}
