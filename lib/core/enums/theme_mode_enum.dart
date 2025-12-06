/// Enum for available theme modes
enum AppThemeMode {
  light,
  dark,
  midnight;
  
  String get displayName {
    switch (this) {
      case AppThemeMode.light:
        return 'Light Theme';
      case AppThemeMode.dark:
        return 'Dark Theme';
      case AppThemeMode.midnight:
        return 'Midnight Theme';
    }
  }
  
  String get assetPath {
    switch (this) {
      case AppThemeMode.light:
        return 'assets/Light Theme.svg';
      case AppThemeMode.dark:
        return 'assets/Dark Theme.svg';
      case AppThemeMode.midnight:
        return 'assets/Midnight Theme.svg';
    }
  }
}
