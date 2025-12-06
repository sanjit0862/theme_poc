/// App-wide constants
class AppConstants {
  // App Information
  static const String appName = 'Theme POC';
  static const String appVersion = '1.0.0';
  
  // Theme Keys
  static const String themePreferenceKey = 'selected_theme';
  
  // Asset Paths
  static const String lightThemeAsset = 'assets/Light Theme.svg';
  static const String darkThemeAsset = 'assets/Dark Theme.svg';
  static const String midnightThemeAsset = 'assets/Midnight Theme.svg';
  
  // Animation Durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);
  
  // Spacing
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0;
  static const double spacingXL = 32.0;
  
  // Border Radius
  static const double borderRadiusS = 8.0;
  static const double borderRadiusM = 12.0;
  static const double borderRadiusL = 16.0;
  static const double borderRadiusXL = 24.0;
}
