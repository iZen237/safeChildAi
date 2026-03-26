import 'package:flutter/material.dart';
import 'package:safechild_ai/models/user.dart';
import 'package:safechild_ai/services/auth_service.dart';
import 'package:safechild_ai/services/api_service.dart';

/// Provider ChangeNotifier pour gérer l'état d'authentification
class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final ApiService _apiService = ApiService();

  // État privé
  User? _currentUser;
  bool _isLoading = false;
  bool _isAuthenticated = false;
  String? _errorMessage;

  // Getters publics
  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;
  String? get errorMessage => _errorMessage;

  /// Initialise le provider en vérifiant la session existante
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    try {
      _isAuthenticated = await _authService.isAuthenticated();
      if (_isAuthenticated) {
        _currentUser = await _authService.getCurrentUser();
      }
    } catch (e) {
      _errorMessage = 'Erreur lors de l\'initialisation: $e';
      _isAuthenticated = false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Connecte un utilisateur
  /// [email] - Adresse email
  /// [password] - Mot de passe
  /// Retourne true si la connexion est réussie, false sinon
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _currentUser = await _authService.login(email, password);
      _isAuthenticated = true;
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Erreur de connexion: ${e.toString()}';
      _isAuthenticated = false;
      _currentUser = null;
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Enregistre un nouvel utilisateur
  /// [fullName] - Nom complet
  /// [email] - Adresse email
  /// [phoneNumber] - Numéro de téléphone
  /// [password] - Mot de passe
  /// Retourne true si l'enregistrement est réussi
  Future<bool> register(
    String fullName,
    String email,
    String phoneNumber,
    String password,
  ) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _currentUser = await _authService.register(
        fullName,
        email,
        phoneNumber,
        password,
      );
      _isAuthenticated = true;
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Erreur d\'enregistrement: ${e.toString()}';
      _isAuthenticated = false;
      _currentUser = null;
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Déconnecte l'utilisateur actuel
  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _authService.logout();
      _currentUser = null;
      _isAuthenticated = false;
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Erreur lors de la déconnexion: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Met à jour le profil de l'utilisateur
  /// [fullName] - Nouveau nom complet (optionnel)
  /// [phoneNumber] - Nouveau numéro de téléphone (optionnel)
  /// [profilePhotoUrl] - URL de la nouvelle photo (optionnel)
  Future<bool> updateProfile({
    String? fullName,
    String? phoneNumber,
    String? profilePhotoUrl,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _currentUser = await _authService.updateProfile(
        fullName: fullName,
        phoneNumber: phoneNumber,
        profilePhotoUrl: profilePhotoUrl,
      );
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Erreur lors de la mise à jour: ${e.toString()}';
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Change le mot de passe
  /// [oldPassword] - Ancien mot de passe
  /// [newPassword] - Nouveau mot de passe
  Future<bool> changePassword(String oldPassword, String newPassword) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _authService.changePassword(oldPassword, newPassword);
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Erreur lors du changement: ${e.toString()}';
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Demande une réinitialisation de mot de passe
  /// [email] - Email de l'utilisateur
  Future<bool> requestPasswordReset(String email) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _authService.requestPasswordReset(email);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Erreur: ${e.toString()}';
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Réinitialise le mot de passe
  /// [token] - Token de réinitialisation
  /// [newPassword] - Nouveau mot de passe
  Future<bool> resetPassword(String token, String newPassword) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _authService.resetPassword(token, newPassword);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Erreur: ${e.toString()}';
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Efface le message d'erreur
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    super.dispose();
  }
}
