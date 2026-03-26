import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:safechild_ai/config/app_config.dart';
import 'package:safechild_ai/models/user.dart';
import 'package:safechild_ai/services/api_service.dart';
import 'dart:convert';

/// Service d'authentification centralisé pour SafeChild AI
class AuthService {
  final ApiService _apiService = ApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  /// Instance unique du service (Singleton)
  static final AuthService _instance = AuthService._internal();

  factory AuthService() {
    return _instance;
  }

  AuthService._internal();

  /// Connecte un utilisateur avec email et mot de passe
  /// Retourne l'utilisateur connecté
  /// Lève une [ApiException] en cas d'erreur
  Future<User> login(String email, String password) async {
    try {
      final response = await _apiService.post(
        '/auth/login',
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response != null && response['token'] != null) {
        // Sauvegarder le token
        await _apiService.saveToken(response['token']);

        // Sauvegarder les données utilisateur
        final user = User.fromJson(response['user'] ?? response);
        await _saveUserData(user);

        return user;
      } else {
        throw ApiException('Réponse invalide du serveur', 400);
      }
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Erreur de connexion: $e', 0);
    }
  }

  /// Enregistre un nouvel utilisateur
  /// [fullName] - Nom complet du parent
  /// [email] - Adresse email
  /// [phoneNumber] - Numéro de téléphone (ex: +237xxxxxxxxx)
  /// [password] - Mot de passe
  /// Retourne l'utilisateur créé
  Future<User> register(
    String fullName,
    String email,
    String phoneNumber,
    String password,
  ) async {
    try {
      final response = await _apiService.post(
        '/auth/register',
        data: {
          'fullName': fullName,
          'email': email,
          'phoneNumber': phoneNumber,
          'password': password,
        },
      );

      if (response != null && response['token'] != null) {
        // Sauvegarder le token
        await _apiService.saveToken(response['token']);

        // Sauvegarder les données utilisateur
        final user = User.fromJson(response['user'] ?? response);
        await _saveUserData(user);

        return user;
      } else {
        throw ApiException('Erreur lors de la création du compte', 400);
      }
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Erreur d\'enregistrement: $e', 0);
    }
  }

  /// Déconnecte l'utilisateur actuel
  Future<void> logout() async {
    try {
      // Appeler l'endpoint de déconnexion sur le serveur
      await _apiService.post('/auth/logout');
    } catch (e) {
      print('Erreur lors de la déconnexion serveur: $e');
    } finally {
      // Nettoyer les données locales
      await _apiService.deleteToken();
      await _secureStorage.delete(key: AppConfig.KEY_USER_DATA);
      await _secureStorage.delete(key: AppConfig.KEY_CURRENT_USER);
    }
  }

  /// Récupère l'utilisateur actuellement connecté
  Future<User?> getCurrentUser() async {
    try {
      // D'abord essayer de récupérer les données locales en cache
      final cachedUserJson =
          await _secureStorage.read(key: AppConfig.KEY_CURRENT_USER);
      if (cachedUserJson != null) {
        try {
          final userMap = jsonDecode(cachedUserJson) as Map<String, dynamic>;
          return User.fromJson(userMap);
        } catch (e) {
          print('Erreur lors de la décodage du cache utilisateur: $e');
        }
      }

      // Si pas de cache, récupérer depuis le serveur
      if (await hasValidToken()) {
        final response = await _apiService.get('/auth/me');
        if (response != null) {
          final user = User.fromJson(response);
          await _saveUserData(user);
          return user;
        }
      }

      return null;
    } catch (e) {
      print('Erreur lors de la récupération de l\'utilisateur: $e');
      return null;
    }
  }

  /// Vérifie si l'utilisateur est authentifié
  Future<bool> isAuthenticated() async {
    return await _apiService.hasValidToken();
  }

  /// Met à jour le profil de l'utilisateur
  /// [fullName] - Nouveau nom complet (optionnel)
  /// [phoneNumber] - Nouveau numéro de téléphone (optionnel)
  /// [profilePhotoUrl] - URL de la nouvelle photo de profil (optionnel)
  Future<User> updateProfile({
    String? fullName,
    String? phoneNumber,
    String? profilePhotoUrl,
  }) async {
    try {
      final data = <String, dynamic>{};
      if (fullName != null) data['fullName'] = fullName;
      if (phoneNumber != null) data['phoneNumber'] = phoneNumber;
      if (profilePhotoUrl != null) data['profilePhotoUrl'] = profilePhotoUrl;

      final response = await _apiService.put(
        '/auth/profile',
        data: data,
      );

      if (response != null) {
        final user = User.fromJson(response);
        await _saveUserData(user);
        return user;
      } else {
        throw ApiException('Erreur lors de la mise à jour du profil', 400);
      }
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Erreur: $e', 0);
    }
  }

  /// Change le mot de passe de l'utilisateur
  /// [oldPassword] - Ancien mot de passe
  /// [newPassword] - Nouveau mot de passe
  Future<void> changePassword(String oldPassword, String newPassword) async {
    try {
      await _apiService.post(
        '/auth/change-password',
        data: {
          'oldPassword': oldPassword,
          'newPassword': newPassword,
        },
      );
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Erreur lors du changement de mot de passe: $e', 0);
    }
  }

  /// Demande une réinitialisation de mot de passe
  /// [email] - Email de l'utilisateur
  Future<void> requestPasswordReset(String email) async {
    try {
      await _apiService.post(
        '/auth/forgot-password',
        data: {'email': email},
      );
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Erreur lors de la demande de réinitialisation: $e', 0);
    }
  }

  /// Réinitialise le mot de passe avec un token
  /// [token] - Token reçu par email
  /// [newPassword] - Nouveau mot de passe
  Future<void> resetPassword(String token, String newPassword) async {
    try {
      await _apiService.post(
        '/auth/reset-password',
        data: {
          'token': token,
          'newPassword': newPassword,
        },
      );
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Erreur lors de la réinitialisation: $e', 0);
    }
  }

  /// Sauvegarde les données utilisateur localement
  Future<void> _saveUserData(User user) async {
    try {
      final userJson = jsonEncode(user.toJson());
      await _secureStorage.write(
        key: AppConfig.KEY_CURRENT_USER,
        value: userJson,
      );
      await _secureStorage.write(
        key: AppConfig.KEY_USER_DATA,
        value: userJson,
      );
    } catch (e) {
      print('Erreur lors de la sauvegarde des données utilisateur: $e');
    }
  }

  /// Récupère un token valide
  Future<bool> hasValidToken() async {
    return await _apiService.hasValidToken();
  }
}
