import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/enums/theme_mode_enum.dart';
import '../../../core/services/storage_service.dart';

/// Provider for managing theme state across the application
class ThemeProvider extends ChangeNotifier {
  final StorageService _storageService;
  AppThemeMode _currentTheme = AppThemeMode.light;
  
  ThemeProvider(this._storageService) {
    _loadThemeFromStorage();
  }
  
  AppThemeMode get currentTheme => _currentTheme;
  
  /// Load saved theme from storage
  Future<void> _loadThemeFromStorage() async {
    final savedTheme = _storageService.getString(AppConstants.themePreferenceKey);
    if (savedTheme != null) {
      try {
        _currentTheme = AppThemeMode.values.firstWhere(
          (theme) => theme.name == savedTheme,
          orElse: () => AppThemeMode.light,
        );
        notifyListeners();
      } catch (e) {
        // If parsing fails, keep default theme
        _currentTheme = AppThemeMode.light;
      }
    }
  }
  
  /// Change the current theme
  Future<void> setTheme(AppThemeMode theme) async {
    if (_currentTheme != theme) {
      _currentTheme = theme;
      await _storageService.saveString(
        AppConstants.themePreferenceKey,
        theme.name,
      );
      notifyListeners();
    }
  }
  
  /// Toggle between themes
  Future<void> toggleTheme() async {
    final nextTheme = AppThemeMode.values[
      (_currentTheme.index + 1) % AppThemeMode.values.length
    ];
    await setTheme(nextTheme);
  }
}
