import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/di/service_locator.dart';
import 'core/theme/app_themes.dart';
import 'core/enums/theme_mode_enum.dart';
import 'features/theme/providers/theme_provider.dart';
import 'features/home/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize dependency injection
  await setupServiceLocator();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeProvider>.value(
          value: sl<ThemeProvider>(),
        ),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Theme POC',
            debugShowCheckedModeBanner: false,
            theme: _getThemeData(themeProvider.currentTheme),
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
  
  ThemeData _getThemeData(AppThemeMode themeMode) {
    switch (themeMode) {
      case AppThemeMode.light:
        return AppThemes.lightTheme;
      case AppThemeMode.dark:
        return AppThemes.darkTheme;
      case AppThemeMode.midnight:
        return AppThemes.midnightTheme;
    }
  }
}
