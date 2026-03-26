import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:safechild_ai/providers/auth_provider.dart';
import 'package:safechild_ai/utils/constants.dart';
import 'package:safechild_ai/utils/validators.dart';

/// Écran d'inscription
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  String? _errorMessage;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (_formKey.currentState!.validate()) {
      final authProvider = context.read<AuthProvider>();

      final success = await authProvider.register(
        _fullNameController.text.trim(),
        _emailController.text.trim(),
        _phoneController.text.trim(),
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
          decoration: BoxDecoration(
            gradient: AppConstants.PRIMARY_GRADIENT,
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.PADDING_LG),
              child: Column(
                children: [
                  // Logo
                  SizedBox(
                    height: 60,
                    child: Center(
                      child: Text(
                        '🛡️',
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                    ),
                  ),

                  // Titre
                  Text(
                    AppStrings.REGISTER_TITLE,
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          color: AppConstants.BACKGROUND_WHITE,
                          fontWeight: FontWeight.bold,
                        ),
                  ),

                  const SizedBox(height: 10),

                  // Sous-titre
                  Text(
                    AppStrings.REGISTER_SUBTITLE,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppConstants.BACKGROUND_WHITE.withOpacity(0.8),
                        ),
                  ),

                  const SizedBox(height: 30),

                  // Formulaire
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Nom complet
                        TextFormField(
                          controller: _fullNameController,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            hintText: AppStrings.REGISTER_FULLNAME,
                            prefixIcon: const Icon(Icons.person_outlined),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                AppConstants.RADIUS_LG,
                              ),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          validator: AppValidators.validateFullName,
                        ),

                        const SizedBox(height: AppConstants.PADDING_MD),

                        // Email
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            hintText: AppStrings.REGISTER_EMAIL,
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

                        const SizedBox(height: AppConstants.PADDING_MD),

                        // Téléphone camerounais
                        TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            hintText: AppStrings.REGISTER_PHONE,
                            helperText: '+237 6XX XXX XXX ou 6XX XXX XXX',
                            prefixIcon: const Icon(Icons.phone_outlined),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                AppConstants.RADIUS_LG,
                              ),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          validator: AppValidators.validatePhone,
                        ),

                        const SizedBox(height: AppConstants.PADDING_MD),

                        // Mot de passe
                        TextFormField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            hintText: AppStrings.REGISTER_PASSWORD,
                            helperText:
                                'Min 8 caractères, majuscule, minuscule, chiffre, caractère spécial',
                            prefixIcon: const Icon(Icons.lock_outlined),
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
                          validator: AppValidators.validatePassword,
                        ),

                        const SizedBox(height: AppConstants.PADDING_MD),

                        // Confirmation du mot de passe
                        TextFormField(
                          controller: _confirmPasswordController,
                          obscureText: _obscureConfirmPassword,
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            hintText:
                                AppStrings.REGISTER_CONFIRM_PASSWORD,
                            prefixIcon: const Icon(Icons.lock_outlined),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscureConfirmPassword
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscureConfirmPassword =
                                      !_obscureConfirmPassword;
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
                          validator: (value) =>
                              AppValidators.validatePasswordConfirm(
                            _passwordController.text,
                            value,
                          ),
                        ),

                        const SizedBox(height: AppConstants.PADDING_MD),

                        // Message d'erreur
                        if (_errorMessage != null)
                          Container(
                            padding: const EdgeInsets.all(
                              AppConstants.PADDING_SM,
                            ),
                            decoration: BoxDecoration(
                              color: AppConstants.ERROR_RED.withOpacity(0.2),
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

                        const SizedBox(height: AppConstants.PADDING_LG),

                        // Bouton d'inscription
                        Consumer<AuthProvider>(
                          builder: (context, authProvider, _) {
                            return SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                onPressed: authProvider.isLoading
                                    ? null
                                    : _handleRegister,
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
                                              AlwaysStoppedAnimation<Color>(
                                                  Colors.white),
                                        ),
                                      )
                                    : Text(
                                        AppStrings.REGISTER_BUTTON,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge
                                            ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: AppConstants.PADDING_MD),

                        // Lien vers connexion
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              AppStrings.HAVE_ACCOUNT,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: AppConstants.BACKGROUND_WHITE,
                                  ),
                            ),
                            TextButton(
                              onPressed: () {
                                context.go('/login');
                              },
                              child: Text(
                                AppStrings.LOGIN_TITLE,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: AppConstants.ACCENT_ORANGE,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),
                      ],
                    ),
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
