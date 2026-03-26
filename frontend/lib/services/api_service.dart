import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:safechild_ai/config/app_config.dart';

/// Service HTTP centralisé utilisant Dio pour toutes les requêtes API
class ApiService {
  late final Dio _dio;
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  /// Instance unique du service (Singleton)
  static final ApiService _instance = ApiService._internal();

  factory ApiService() {
    return _instance;
  }

  ApiService._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.API_BASE_URL,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        contentType: 'application/json',
      ),
    );

    // Ajouter les intercepteurs
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: _onRequest,
        onResponse: _onResponse,
        onError: _onError,
      ),
    );
  }

  /// Intercepteur pour les requêtes - ajoute le token JWT
  Future<void> _onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final token = await _secureStorage.read(key: AppConfig.KEY_AUTH_TOKEN);
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    } catch (e) {
      print('Erreur lors de la lecture du token: $e');
    }
    return handler.next(options);
  }

  /// Intercepteur pour les réponses
  void _onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) {
    return handler.next(response);
  }

  /// Intercepteur pour les erreurs
  Future<void> _onError(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    if (error.response?.statusCode == 401) {
      // Token expiré ou invalide - efface le token
      await _secureStorage.delete(key: AppConfig.KEY_AUTH_TOKEN);
      // Redirection vers login devrait être gérée par le provider
    }
    return handler.next(error);
  }

  /// Effectue une requête GET
  /// [endpoint] - Chemin relatif à l'API
  /// [queryParameters] - Paramètres de requête optionnels
  Future<dynamic> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
      );
      return response.data;
    on DioException catch (e) {
      _handleError(e);
    }
  }

  /// Effectue une requête POST
  /// [endpoint] - Chemin relatif à l'API
  /// [data] - Corps de la requête
  /// [queryParameters] - Paramètres de requête optionnels
  Future<dynamic> post(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  /// Effectue une requête PUT
  /// [endpoint] - Chemin relatif à l'API
  /// [data] - Corps de la requête
  Future<dynamic> put(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.put(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  /// Effectue une requête DELETE
  /// [endpoint] - Chemin relatif à l'API
  Future<dynamic> delete(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.delete(
        endpoint,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  /// Gestion centralisée des erreurs
  void _handleError(DioException error) {
    String errorMessage = 'Une erreur est survenue';

    if (error.response != null) {
      switch (error.response!.statusCode) {
        case 400:
          errorMessage = 'Requête invalide';
          break;
        case 401:
          errorMessage = 'Non authentifié';
          break;
        case 403:
          errorMessage = 'Accès refusé';
          break;
        case 404:
          errorMessage = 'Ressource non trouvée';
          break;
        case 500:
          errorMessage = 'Erreur serveur';
          break;
        default:
          errorMessage = error.response?.data['message'] ?? errorMessage;
      }
    } else if (error.type == DioExceptionType.connectionTimeout) {
      errorMessage = 'Délai d\'attente dépassé';
    } else if (error.type == DioExceptionType.receiveTimeout) {
      errorMessage = 'Délai de réception dépassé';
    }

    throw ApiException(errorMessage, error.response?.statusCode ?? 0);
  }

  /// Stocke le token JWT de manière sécurisée
  Future<void> saveToken(String token) async {
    await _secureStorage.write(key: AppConfig.KEY_AUTH_TOKEN, value: token);
  }

  /// Récupère le token JWT
  Future<String?> getToken() async {
    return await _secureStorage.read(key: AppConfig.KEY_AUTH_TOKEN);
  }

  /// Supprime le token JWT
  Future<void> deleteToken() async {
    await _secureStorage.delete(key: AppConfig.KEY_AUTH_TOKEN);
  }

  /// Vérifie s'il y a un token valide
  Future<bool> hasValidToken() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }
}

/// Exception personnalisée pour les erreurs API
class ApiException implements Exception {
  final String message;
  final int statusCode;

  ApiException(this.message, this.statusCode);

  @override
  String toString() => 'ApiException: $message (Status: $statusCode)';
}
