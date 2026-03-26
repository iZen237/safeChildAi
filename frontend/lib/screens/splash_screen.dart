import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:safechild_ai/providers/auth_provider.dart';
import 'package:safechild_ai/utils/constants.dart';

/// Écran de démarrage avec logo et redirection automatique
class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimation();
    _checkAuthentication();
  }

  void _initializeAnimation() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _animationController.forward();
  }

  Future<void> _checkAuthentication() async {
    // Attendre 2 secondes pour afficher le splash
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    final authProvider = context.read<AuthProvider>();
    await authProvider.initialize();

    if (!mounted) return;

    if (authProvider.isAuthenticated) {
      context.go('/dashboard');
    } else {
      context.go('/login');
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: AppConstants.PRIMARY_GRADIENT,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo avec animation
              FadeTransition(
                opacity: _fadeAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: AppConstants.BACKGROUND_WHITE,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: const [AppConstants.SHADOW_LG],
                    ),
                    child: Center(
                      child: Text(
                        '🛡️',
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Titre avec animation
              FadeTransition(
                opacity: _fadeAnimation,
                child: Text(
                  'SafeChild AI',
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                        color: AppConstants.BACKGROUND_WHITE,
                        fontWeight: FontWeight.bold,
                      ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 10),

              // Sous-titre
              FadeTransition(
                opacity: _fadeAnimation,
                child: Text(
                  'Protection numérique pour enfants',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppConstants.BACKGROUND_WHITE.withOpacity(0.8),
                      ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 80),

              // Indicateur de chargement
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppConstants.BACKGROUND_WHITE,
                ),
                strokeWidth: 3,
              ),

              const SizedBox(height: 20),

              // Texte de chargement
              FadeTransition(
                opacity: _fadeAnimation,
                child: Text(
                  'Chargement...',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppConstants.BACKGROUND_WHITE.withOpacity(0.7),
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
