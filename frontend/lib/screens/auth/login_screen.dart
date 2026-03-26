import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:safechild_ai/providers/auth_provider.dart';
import 'package:safechild_ai/utils/constants.dart';
import 'package:safechild_ai/utils/validators.dart';

/// Écran de connexion
class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      final authProvider = context.read<AuthProvider>();
      
      final success = await authProvider.login(
        _emailController.text.trim(),
        _passwordController.text,
      );

      if (!mounted) return;

      if (success) {
        context.go('/dashboard');
      } else {
        setState(() {
          _errorMessage = authProvider.errorMessage;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          decoration: BoxDecoration(
            gradient: AppConstants.PRIMARY_GRADIENT,
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.PADDING_LG),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Logo
                  SizedBox(
                    height: 80,
                    child: Center(
                      child: Text(
                        '🛡️',
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                    ),
                  ),

                  // Formulaire de connexion
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Titre
                        Text(
                          AppStrings.LOGIN_TITLE,
                          style:
                              Theme.of(context).textTheme.displaySmall?.copyWith(
                                    color: AppConstants.BACKGROUND_WHITE,
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),

                        const SizedBox(height: 10),

                        // Sous-titre
                        Text(
                          AppStrings.LOGIN_SUBTITLE,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppConstants.BACKGROUND_WHITE
                                        .withOpacity(0.8),
                                  ),
                        ),

                        const SizedBox(height: 40),

                        // Formulaire
                        Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              // Email
                              TextFormField(
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                decoration: InputDecoration(
                                  hintText: AppStrings.LOGIN_EMAIL,
                                  prefixIcon: const Icon(Icons.email_outlined),
                                  filled: true,
                                  fillColor: Colors.white,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      AppConstants.RADIUS_LG,
                                    ),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                validator: AppValidators.validateEmail,
                              ),

                              const SizedBox(
                                  height: AppConstants.PADDING_MD),

                              // Mot de passe
                              TextFormField(
                                controller: _passwordController,
                                obscureText: _obscurePassword,
                                decoration: InputDecoration(
                                  hintText: AppStrings.LOGIN_PASSWORD,
                                  prefixIcon:
                                      const Icon(Icons.lock_outlined),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _obscurePassword
                                          ? Icons.visibility_off_outlined
                                          : Icons.visibility_outlined,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _obscurePassword = !_obscurePassword;
                                      });
                                    },
                                  ),
                                  filled: true,
                                  fillColor: Colors.white,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      AppConstants.RADIUS_LG,
                                    ),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                validator:
                                    AppValidators.validatePasswordSimple,
                              ),

                              const SizedBox(
                                  height: AppConstants.PADDING_MD),

                              // Message d'erreur
                              if (_errorMessage != null)
                                Container(
                                  padding: const EdgeInsets.all(
                                    AppConstants.PADDING_SM,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppConstants.ERROR_RED
                                        .withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(
                                      AppConstants.RADIUS_MD,
                                    ),
                                  ),
                                  child: Text(
                                    _errorMessage!,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: Colors.white,
                                        ),
                                  ),
                                ),

                              const SizedBox(
                                  height: AppConstants.PADDING_LG),

                              // Bouton de connexion
                              Consumer<AuthProvider>(
                                builder: (context, authProvider, _) {
                                  return SizedBox(
                                    width: double.infinity,
                                    height: 50,
                                    child: ElevatedButton(
                                      onPressed: authProvider.isLoading
                                          ? null
                                          : _handleLogin,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            AppConstants.ACCENT_ORANGE,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            AppConstants.RADIUS_LG,
                                          ),
                                        ),
                                      ),
                                      child: authProvider.isLoading
                                          ? const SizedBox(
                                              width: 20,
                                              height: 20,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                valueColor:
                                                    AlwaysStoppedAnimation<
                                                        Color>(Colors.white),
                                              ),
                                            )
                                          : Text(
                                              AppStrings.LOGIN_BUTTON,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyLarge
                                                  ?.copyWith(
                                                    color: Colors.white,
                                                    fontWeight:
                                                        FontWeight.bold,
                                                  ),
                                            ),
                                    ),
                                  );
                                },
                              ),

                              const SizedBox(
                                  height: AppConstants.PADDING_MD),

                              // Lien mot de passe oublié
                              TextButton(
                                onPressed: () {
                                  // Rediriger vers écran réinitialisation
                                },
                                child: Text(
                                  AppStrings.FORGOT_PASSWORD,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: Colors.white,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Lien vers inscription
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppStrings.NO_ACCOUNT,
                        style:
                            Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: AppConstants.BACKGROUND_WHITE,
                                ),
                      ),
                      TextButton(
                        onPressed: () {
                          context.go('/register');
                        },
                        child: Text(
                          AppStrings.CREATE_ACCOUNT,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppConstants.ACCENT_ORANGE,
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
