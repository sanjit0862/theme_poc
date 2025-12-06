import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/storage_service.dart';
import '../../features/theme/providers/theme_provider.dart';

/// Service locator for dependency injection
final GetIt sl = GetIt.instance;

/// Initialize all dependencies
Future<void> setupServiceLocator() async {
  // Core Services
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(sharedPreferences);
  
  sl.registerSingleton<StorageService>(
    StorageService(sl<SharedPreferences>()),
  );
  
  // Providers
  sl.registerSingleton<ThemeProvider>(
    ThemeProvider(sl<StorageService>()),
  );
}
