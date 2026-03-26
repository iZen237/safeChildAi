import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

/// Modèle représentant un utilisateur parent dans SafeChild AI
@JsonSerializable()
class User {
  /// Identifiant unique de l'utilisateur
  final String id;

  /// Nom complet du parent
  final String fullName;

  /// Adresse email
  final String email;

  /// Numéro de téléphone
  final String phoneNumber;

  /// Photo de profil (URL)
  @JsonKey(defaultValue: '')
  final String? profilePhotoUrl;

  /// Nombre d'enfants associés
  @JsonKey(defaultValue: 0)
  final int childrenCount;

  /// Plan d'abonnement (Free, Premium, Pro)
  @JsonKey(defaultValue: 'Free')
  final String subscriptionPlan;

  /// Date de création du compte
  @JsonKey(defaultValue: '')
  final String? createdAt;

  /// Date de dernière mise à jour
  @JsonKey(defaultValue: '')
  final String? updatedAt;

  /// Indique si le compte est actif
  @JsonKey(defaultValue: true)
  final bool isActive;

  /// Notifications activées
  @JsonKey(defaultValue: true)
  final bool notificationsEnabled;

  User({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    this.profilePhotoUrl,
    this.childrenCount = 0,
    this.subscriptionPlan = 'Free',
    this.createdAt,
    this.updatedAt,
    this.isActive = true,
    this.notificationsEnabled = true,
  });

  /// Crée une instance User à partir d'une map JSON
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  /// Convertit l'instance User en map JSON
  Map<String, dynamic> toJson() => _$UserToJson(this);

  /// Crée une copie de l'utilisateur avec des modifications optionnelles
  User copyWith({
    String? id,
    String? fullName,
    String? email,
    String? phoneNumber,
    String? profilePhotoUrl,
    int? childrenCount,
    String? subscriptionPlan,
    String? createdAt,
    String? updatedAt,
    bool? isActive,
    bool? notificationsEnabled,
  }) {
    return User(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profilePhotoUrl: profilePhotoUrl ?? this.profilePhotoUrl,
      childrenCount: childrenCount ?? this.childrenCount,
      subscriptionPlan: subscriptionPlan ?? this.subscriptionPlan,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }

  @override
  String toString() => 'User(id: $id, fullName: $fullName, email: $email)';
}
