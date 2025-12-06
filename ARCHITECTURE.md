# Project Architecture Documentation

## Overview
This document describes the architecture and design decisions for the Theme POC Flutter application.

## Architecture Pattern: Clean Architecture

### Layer Separation

```
┌─────────────────────────────────────────┐
│         Presentation Layer              │
│  (UI, Widgets, Screens, Providers)      │
└─────────────────────────────────────────┘
                   ↓
┌─────────────────────────────────────────┐
│           Core Layer                    │
│  (Services, Theme, Constants, DI)       │
└─────────────────────────────────────────┘
                   ↓
┌─────────────────────────────────────────┐
│          Data Layer                     │
│  (Storage, Shared Preferences)          │
└─────────────────────────────────────────┘
```

## Directory Structure Explanation

### `/lib/core/`
Contains application-wide utilities, services, and configurations.

#### `/core/constants/`
- **app_constants.dart**: Centralized constants
  - App metadata
  - Asset paths
  - Spacing values
  - Border radius values
  - Animation durations

#### `/core/di/`
- **service_locator.dart**: Dependency Injection configuration
  - Uses GetIt package
  - Registers all services and providers
  - Singleton pattern for shared instances

#### `/core/enums/`
- **theme_mode_enum.dart**: Type-safe theme enumeration
  - Light, Dark, Midnight modes
  - Helper methods for display names and asset paths

#### `/core/services/`
- **storage_service.dart**: Local storage abstraction
  - Wraps SharedPreferences
  - Provides type-safe storage methods
  - Handles data persistence

#### `/core/theme/`
- **app_themes.dart**: Theme configurations
  - Defines all theme data
  - Uses Material Design 3
  - Includes Google Fonts integration
  - Custom color schemes

### `/lib/features/`
Contains feature-based modules.

#### `/features/home/`
Home feature module containing the main screen.

##### `/features/home/screens/`
- **home_screen.dart**: Main application screen
  - Theme preview display
  - Interactive theme selector
  - Statistics cards
  - Feature showcase

##### `/features/home/widgets/`
Reusable widgets for the home feature:
- **feature_card.dart**: Displays feature information
- **stats_card.dart**: Shows statistics with icons
- **theme_selector_card.dart**: Interactive theme selection

#### `/features/theme/`
Theme management feature module.

##### `/features/theme/providers/`
- **theme_provider.dart**: Theme state management
  - ChangeNotifier implementation
  - Theme persistence
  - Theme switching logic

## Design Patterns

### 1. Provider Pattern (State Management)
```dart
// Provider setup
ChangeNotifierProvider<ThemeProvider>(
  value: sl<ThemeProvider>(),
)

// Consumer usage
Consumer<ThemeProvider>(
  builder: (context, themeProvider, child) {
    // Build UI based on theme state
  },
)
```

**Benefits:**
- Reactive UI updates
- Minimal boilerplate
- Easy to test

### 2. Service Locator Pattern (Dependency Injection)
```dart
// Registration
sl.registerSingleton<StorageService>(
  StorageService(sl<SharedPreferences>()),
);

// Usage
final storage = sl<StorageService>();
```

**Benefits:**
- Loose coupling
- Easy mocking for tests
- Single source of truth

### 3. Repository Pattern (Data Access)
The StorageService acts as a repository for local data:
- Abstracts storage implementation
- Provides clean API
- Easy to swap implementations

## State Management Flow

```
User Interaction
       ↓
ThemeProvider.setTheme()
       ↓
StorageService.saveString()
       ↓
notifyListeners()
       ↓
UI Rebuilds with new theme
```

## Theme Management

### Theme Selection Flow
1. User selects theme from UI
2. `ThemeProvider.setTheme()` called
3. New theme saved to SharedPreferences
4. Provider notifies all listeners
5. App rebuilds with new ThemeData
6. Theme persisted for next app launch

### Theme Configuration
Each theme includes:
- Color scheme (Material Design 3)
- Text theme (Google Fonts)
- AppBar theme
- Card theme
- Button themes
- Other component themes

## Component Architecture

### Atomic Design Principles
- **Atoms**: Basic UI elements (Icon, Text)
- **Molecules**: Simple components (StatsCard, FeatureCard)
- **Organisms**: Complex components (ThemeSelector)
- **Templates**: Screen layouts (HomeScreen)

## Data Flow

### App Initialization
1. `main()` called
2. `WidgetsFlutterBinding.ensureInitialized()`
3. `setupServiceLocator()` - DI setup
4. `runApp(MyApp())`
5. Provider setup
6. ThemeProvider loads saved theme
7. App renders with saved theme

### Theme Change
1. User taps theme selector
2. Event propagates to ThemeProvider
3. Theme validated and updated
4. Saved to local storage
5. Listeners notified
6. UI rebuilds

## Testing Strategy

### Unit Tests
- Service classes (StorageService)
- Provider logic (ThemeProvider)
- Utility functions

### Widget Tests
- Individual widgets
- Screen layouts
- User interactions

### Integration Tests
- Theme switching flow
- Data persistence
- Navigation

## Performance Considerations

1. **Lazy Loading**: Services initialized only when needed
2. **Const Constructors**: Immutable widgets for better performance
3. **Selective Rebuilds**: Consumer only rebuilds affected widgets
4. **Cached Themes**: Theme objects created once and reused

## Scalability

### Adding New Features
1. Create feature folder in `/features/`
2. Add screens, widgets, providers as needed
3. Register providers in service locator
4. Update navigation if required

### Adding New Themes
1. Add SVG asset to `/assets/`
2. Add theme mode to enum
3. Create theme configuration
4. Update theme selection logic

## Code Quality Practices

1. **Naming Conventions**
   - Classes: PascalCase
   - Variables/Functions: camelCase
   - Constants: camelCase with const
   - Private members: _prefixed

2. **File Organization**
   - One class per file
   - Related files grouped in folders
   - Clear, descriptive names

3. **Documentation**
   - Doc comments for public APIs
   - Inline comments for complex logic
   - README for project overview

4. **Error Handling**
   - Try-catch for risky operations
   - Fallback values
   - User-friendly error messages

## Security Considerations

1. **Data Storage**
   - Non-sensitive data only in SharedPreferences
   - No hardcoded secrets
   - Validate user input

2. **Dependencies**
   - Use trusted packages
   - Keep dependencies updated
   - Review security advisories

## Deployment Checklist

- [ ] Remove debug prints
- [ ] Update version numbers
- [ ] Test on all target platforms
- [ ] Run flutter analyze
- [ ] Run flutter test
- [ ] Optimize assets
- [ ] Update README
- [ ] Create release notes

## Maintenance Guidelines

1. **Regular Updates**
   - Update Flutter SDK quarterly
   - Update dependencies monthly
   - Review deprecated APIs

2. **Code Reviews**
   - Review all PRs
   - Check for code quality
   - Ensure tests pass

3. **Monitoring**
   - Track app crashes
   - Monitor performance
   - Gather user feedback

## Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style)
- [Material Design](https://m3.material.io/)
- [Provider Package](https://pub.dev/packages/provider)
- [GetIt Package](https://pub.dev/packages/get_it)

---

**Last Updated**: November 2025
