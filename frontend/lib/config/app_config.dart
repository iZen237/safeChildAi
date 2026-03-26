/// Configuration globale de l'application SafeChild AI
class AppConfig {
  // API Configuration
  static const String API_BASE_URL = 'https://api.safechild-ai.cm';
  static const String API_TIMEOUT = '30';

  // Application Info
  static const String APP_NAME = 'SafeChild AI';
  static const String APP_VERSION = '1.0.0';
  static const String APP_DESCRIPTION =
      'Protection numérique intelligente pour enfants au Cameroun';

  // SafeChild AI Colors
  static const int PRIMARY_BLUE = 0xFF1565C0;
  static const int SECONDARY_GREEN = 0xFF2E7D32;
  static const int ACCENT_ORANGE = 0xFFF57C00;

  // Additional Colors
  static const int SUCCESS_GREEN = 0xFF4CAF50;
  static const int WARNING_YELLOW = 0xFFFFC107;
  static const int ERROR_RED = 0xFFD32F2F;
  static const int INFO_BLUE = 0xFF2196F3;
  static const int NEUTRAL_GRAY = 0xFF757575;
  static const int LIGHT_GRAY = 0xFFF5F5F5;
  static const int DARK_GRAY = 0xFF212121;
  static const int BACKGROUND_WHITE = 0xFFFFFFFF;

  // Typography
  static const double FONT_SIZE_SMALL = 12.0;
  static const double FONT_SIZE_NORMAL = 14.0;
  static const double FONT_SIZE_MEDIUM = 16.0;
  static const double FONT_SIZE_LARGE = 18.0;
  static const double FONT_SIZE_XLARGE = 24.0;
  static const double FONT_SIZE_HEADING = 28.0;

  // Spacing
  static const double PADDING_SMALL = 8.0;
  static const double PADDING_NORMAL = 16.0;
  static const double PADDING_MEDIUM = 24.0;
  static const double PADDING_LARGE = 32.0;

  // Border Radius
  static const double BORDER_RADIUS_SMALL = 4.0;
  static const double BORDER_RADIUS_NORMAL = 8.0;
  static const double BORDER_RADIUS_MEDIUM = 12.0;
  static const double BORDER_RADIUS_LARGE = 20.0;

  // Icons
  static const String ICON_DASHBOARD = 'assets/icons/dashboard.png';
  static const String ICON_CHILDREN = 'assets/icons/children.png';
  static const String ICON_ALERTS = 'assets/icons/alerts.png';
  static const String ICON_REPORTS = 'assets/icons/reports.png';
  static const String ICON_SETTINGS = 'assets/icons/settings.png';
  static const String LOGO_SAFECHILD = 'assets/images/safechild_logo.png';

  // Storage Keys
  static const String KEY_AUTH_TOKEN = 'auth_token';
  static const String KEY_USER_DATA = 'user_data';
  static const String KEY_CURRENT_USER = 'current_user';
  static const String KEY_DEVICE_ID = 'device_id';

  // Feature Flags
  static const bool ENABLE_ANALYTICS = true;
  static const bool ENABLE_CRASH_REPORTING = true;
  static const bool ENABLE_NOTIFICATIONS = true;

  // Screen Time Limits (in minutes)
  static const int MAX_DAILY_SCREEN_TIME = 480; // 8 hours
  static const int MIN_DAILY_SCREEN_TIME = 30; // 30 minutes
  static const int DEFAULT_DAILY_SCREEN_TIME = 180; // 3 hours

  // Alert Types
  static const List<String> ALERT_TYPES = [
    'INAPPROPRIATE_CONTENT',
    'EXCESSIVE_SCREEN_TIME',
    'DANGEROUS_WEBSITE',
    'BULLYING_DETECTION',
    'LOCATION_ALERT',
    'DEVICE_LOW_BATTERY',
  ];

  // Restriction Levels
  static const Map<String, int> RESTRICTION_LEVELS = {
    'STRICT': 1,
    'MODERATE': 2,
    'LIGHT': 3,
  };
}
