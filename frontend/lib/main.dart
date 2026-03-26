import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:safechild_ai/config/app_config.dart';
import 'package:safechild_ai/config/router.dart';
import 'package:safechild_ai/providers/alert_provider.dart';
import 'package:safechild_ai/providers/auth_provider.dart';
import 'package:safechild_ai/providers/children_provider.dart';
import 'package:safechild_ai/utils/constants.dart';

void main() {
  runApp(const SafeChildApp());
}

/// Application principale SafeChild AI
class SafeChildApp extends StatelessWidget {
  const SafeChildApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Provider d'authentification
        ChangeNotifierProvider(
          create: (_) => AuthProvider(),
        ),
        // Provider pour les enfants
        ChangeNotifierProvider(
          create: (_) => ChildrenProvider(),
        ),
        // Provider pour les alertes
        ChangeNotifierProvider(
          create: (_) => AlertProvider(),
        ),
      ],
      child: MaterialApp.router(
        title: AppConfig.APP_NAME,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          // Couleur primaire (Bleu SafeChild)
          primaryColor: AppConstants.PRIMARY_BLUE,
          useMaterial3: true,

          // Color scheme personnalisé
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppConstants.PRIMARY_BLUE,
            primary: AppConstants.PRIMARY_BLUE,
            secondary: AppConstants.SECONDARY_GREEN,
            tertiary: AppConstants.ACCENT_ORANGE,
            error: AppConstants.ERROR_RED,
            background: AppConstants.LIGHT_GRAY,
            surface: AppConstants.BACKGROUND_WHITE,
          ),

          // AppBar theme
          appBarTheme: AppBarTheme(
            backgroundColor: AppConstants.PRIMARY_BLUE,
            foregroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            titleTextStyle: const TextStyle(
              color: Colors.white,
              fontSize: AppConstants.FONT_SIZE_LG,
              fontWeight: FontWeight.bold,
            ),
          ),

          // Floating Action Button theme
          floatingActionButtonTheme: FloatingActionButtonThemeData(
            backgroundColor: AppConstants.ACCENT_ORANGE,
            foregroundColor: Colors.white,
            elevation: 4,
          ),

          // Elevated Button theme
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.PRIMARY_BLUE,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.PADDING_LG,
                vertical: AppConstants.PADDING_MD,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  AppConstants.RADIUS_LG,
                ),
              ),
              textStyle: const TextStyle(
                fontSize: AppConstants.FONT_SIZE_LG,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          // Text Button theme
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor: AppConstants.PRIMARY_BLUE,
              textStyle: const TextStyle(
                fontSize: AppConstants.FONT_SIZE_MD,
              ),
            ),
          ),

          // Input Decoration theme
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppConstants.PADDING_MD,
              vertical: AppConstants.PADDING_MD,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                AppConstants.RADIUS_LG,
              ),
              borderSide: const BorderSide(
                color: AppConstants.LIGHT_GRAY,
                width: 1,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                AppConstants.RADIUS_LG,
              ),
              borderSide: const BorderSide(
                color: AppConstants.LIGHT_GRAY,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                AppConstants.RADIUS_LG,
              ),
              borderSide: const BorderSide(
                color: AppConstants.PRIMARY_BLUE,
                width: 2,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                AppConstants.RADIUS_LG,
              ),
              borderSide: const BorderSide(
                color: AppConstants.ERROR_RED,
                width: 1,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                AppConstants.RADIUS_LG,
              ),
              borderSide: const BorderSide(
                color: AppConstants.ERROR_RED,
                width: 2,
              ),
            ),
            labelStyle: const TextStyle(
              color: AppConstants.NEUTRAL_GRAY,
              fontSize: AppConstants.FONT_SIZE_MD,
            ),
            hintStyle: TextStyle(
              color: AppConstants.NEUTRAL_GRAY.withOpacity(0.6),
              fontSize: AppConstants.FONT_SIZE_MD,
            ),
            errorStyle: const TextStyle(
              color: AppConstants.ERROR_RED,
              fontSize: AppConstants.FONT_SIZE_SM,
            ),
          ),

          // Card theme
          cardTheme: CardTheme(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                AppConstants.RADIUS_LG,
              ),
            ),
            clipBehavior: Clip.antiAlias,
          ),

          // Typography
          textTheme: const TextTheme(
            displayLarge: TextStyle(
              fontSize: AppConstants.FONT_SIZE_3XL,
              fontWeight: FontWeight.bold,
              color: AppConstants.DARK_GRAY,
            ),
            displayMedium: TextStyle(
              fontSize: AppConstants.FONT_SIZE_2XL,
              fontWeight: FontWeight.bold,
              color: AppConstants.DARK_GRAY,
            ),
            displaySmall: TextStyle(
              fontSize: AppConstants.FONT_SIZE_XL,
              fontWeight: FontWeight.bold,
              color: AppConstants.DARK_GRAY,
            ),
            headlineSmall: TextStyle(
              fontSize: AppConstants.FONT_SIZE_LG,
              fontWeight: FontWeight.w600,
              color: AppConstants.DARK_GRAY,
            ),
            titleMedium: TextStyle(
              fontSize: AppConstants.FONT_SIZE_LG,
              fontWeight: FontWeight.w600,
              color: AppConstants.DARK_GRAY,
            ),
            titleSmall: TextStyle(
              fontSize: AppConstants.FONT_SIZE_MD,
              fontWeight: FontWeight.w600,
              color: AppConstants.DARK_GRAY,
            ),
            bodyLarge: TextStyle(
              fontSize: AppConstants.FONT_SIZE_LG,
              color: AppConstants.DARK_GRAY,
            ),
            bodyMedium: TextStyle(
              fontSize: AppConstants.FONT_SIZE_MD,
              color: AppConstants.DARK_GRAY,
            ),
            bodySmall: TextStyle(
              fontSize: AppConstants.FONT_SIZE_SM,
              color: AppConstants.NEUTRAL_GRAY,
            ),
            labelSmall: TextStyle(
              fontSize: AppConstants.FONT_SIZE_XS,
              fontWeight: FontWeight.w600,
              color: AppConstants.NEUTRAL_GRAY,
            ),
          ),

          // BottomNavigationBar theme
          bottomNavigationBarTheme: BottomNavigationBarThemeData(
            backgroundColor: Colors.white,
            selectedItemColor: AppConstants.PRIMARY_BLUE,
            unselectedItemColor: AppConstants.NEUTRAL_GRAY,
            elevation: 8,
            type: BottomNavigationBarType.fixed,
          ),

          // Dialog theme
          dialogTheme: DialogTheme(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                AppConstants.RADIUS_LG,
              ),
            ),
          ),
        ),
        routerConfig: appRouter,
      ),
    );
  }
}
