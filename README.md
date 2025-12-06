# Quick Start Guide

## 🚀 Running the Application

### Step 1: Verify Flutter Installation
```bash
flutter doctor
```

### Step 2: Get Dependencies
```bash
flutter pub get
```

### Step 3: Run the App
Choose your target platform:

#### Desktop (Recommended for testing)
```bash
# Linux
flutter run -d linux

# macOS
flutter run -d macos

# Windows
flutter run -d windows
```

#### Mobile
```bash
# Android
flutter run -d android

# iOS (macOS only)
flutter run -d ios
```

#### Web
```bash
flutter run -d chrome
```

## 🎨 Using the Application

### Theme Switching
1. **Quick Toggle**: Click the brightness icon in the AppBar
2. **Select Specific Theme**: Tap on any theme card (Light, Dark, or Midnight)

### Features
- **Theme Preview**: See SVG representation of current theme
- **Statistics**: View app metrics
- **Feature Cards**: Explore application capabilities
- **Theme Info**: Click the "Theme Info" FAB for color details

## 📱 Application Structure

### Main Components

1. **Home Screen** (`lib/features/home/screens/home_screen.dart`)
   - Main application interface
   - Theme preview and selection
   - Feature showcase

2. **Theme Provider** (`lib/features/theme/providers/theme_provider.dart`)
   - Manages theme state
   - Handles theme persistence
   - Notifies UI of changes

3. **App Themes** (`lib/core/theme/app_themes.dart`)
   - Defines all theme configurations
   - Material Design 3 implementation
   - Custom color schemes

## 🔧 Development Tips

### Hot Reload
Press `r` in the terminal while app is running to hot reload changes.

### Hot Restart
Press `R` in the terminal to restart the app completely.

### DevTools
```bash
flutter pub global activate devtools
flutter pub global run devtools
```

### Code Analysis
```bash
flutter analyze
```

### Format Code
```bash
flutter format lib/
```

## 🎯 Customization Guide

### Changing Colors
Edit `lib/core/theme/app_themes.dart`:

```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: const Color(0xYourHexColor),
  brightness: Brightness.light,
)
```

### Adding New Features
1. Create folder in `lib/features/your_feature/`
2. Add screens, widgets, providers
3. Register providers in `lib/core/di/service_locator.dart`
4. Add navigation from home screen

### Adding Constants
Edit `lib/core/constants/app_constants.dart`

## 📦 Key Dependencies

```yaml
provider: ^6.1.2          # State management
flutter_svg: ^2.0.10+1    # SVG rendering
shared_preferences: ^2.3.3 # Local storage
get_it: ^8.0.3            # Dependency injection
google_fonts: ^6.2.1      # Custom fonts
```

## 🐛 Troubleshooting

### App doesn't build
```bash
flutter clean
flutter pub get
flutter run
```

### SVG images not showing
- Ensure assets are in `assets/` folder
- Check `pubspec.yaml` has assets section
- Verify file names match exactly (case-sensitive)

### Theme not persisting
- Check SharedPreferences initialization
- Verify service locator is set up correctly
- Ensure async initialization completes

### Import errors
```bash
flutter pub get
```

## 📚 Learning Resources

### Project Architecture
Read `ARCHITECTURE.md` for detailed architecture documentation.

### Best Practices
See `lib/BEST_PRACTICES.dart` for coding standards.

### Flutter Docs
- [Flutter Documentation](https://flutter.dev/docs)
- [Material Design 3](https://m3.material.io/)
- [Provider Package](https://pub.dev/packages/provider)

## 🎓 Understanding the Code

### Service Locator Pattern
```dart
// Registration (in service_locator.dart)
sl.registerSingleton<StorageService>(...)

// Usage (anywhere in the app)
final storage = sl<StorageService>();
```

### Provider Pattern
```dart
// Accessing provider
context.watch<ThemeProvider>() // Rebuilds on change
context.read<ThemeProvider>()  // One-time access
```

### Theme Management
```dart
// Change theme
themeProvider.setTheme(AppThemeMode.dark);

// Toggle theme
themeProvider.toggleTheme();
```

## ⚡ Performance Tips

1. Use `const` constructors wherever possible
2. Extract widgets instead of using builder methods
3. Use `Consumer` for selective rebuilds
4. Keep build methods pure

## 🧪 Testing

### Run Tests
```bash
flutter test
```

### Run Specific Test
```bash
flutter test test/widget_test.dart
```

### Coverage
```bash
flutter test --coverage
```

## 🚢 Building for Production

### Android APK
```bash
flutter build apk --release
```

### Android App Bundle
```bash
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

### Desktop
```bash
flutter build linux --release
flutter build macos --release
flutter build windows --release
```

## 📝 Next Steps

1. ✅ Run the application
2. ✅ Explore theme switching
3. ✅ Read ARCHITECTURE.md
4. ✅ Review code structure
5. ✅ Customize themes
6. ✅ Add new features
7. ✅ Write tests
8. ✅ Deploy!

---

**Happy Coding! 🎉**
