# Theme POC - Visual Project Map

```
theme_poc/
│
├── 📱 APPLICATION ENTRY POINT
│   └── lib/main.dart
│       ├── Initializes dependency injection
│       ├── Sets up Provider
│       └── Launches HomeScreen with theme support
│
├── 🎨 CORE LAYER (Foundation)
│   ├── core/constants/
│   │   └── app_constants.dart
│   │       ├── App metadata
│   │       ├── Asset paths
│   │       ├── Spacing values
│   │       ├── Border radius
│   │       └── Animation durations
│   │
│   ├── core/di/
│   │   └── service_locator.dart
│   │       ├── GetIt configuration
│   │       ├── Service registration
│   │       └── Provider registration
│   │
│   ├── core/enums/
│   │   └── theme_mode_enum.dart
│   │       ├── AppThemeMode.light
│   │       ├── AppThemeMode.dark
│   │       └── AppThemeMode.midnight
│   │
│   ├── core/services/
│   │   └── storage_service.dart
│   │       ├── SharedPreferences wrapper
│   │       ├── Save/Load methods
│   │       └── Type-safe storage
│   │
│   └── core/theme/
│       └── app_themes.dart
│           ├── Light theme config
│           ├── Dark theme config
│           ├── Midnight theme config
│           ├── Google Fonts integration
│           └── Material Design 3
│
├── 🏠 FEATURES LAYER (Business Logic)
│   ├── features/home/
│   │   ├── screens/
│   │   │   └── home_screen.dart
│   │   │       ├── Theme preview
│   │   │       ├── Theme selector
│   │   │       ├── Statistics
│   │   │       ├── Features showcase
│   │   │       └── Theme info dialog
│   │   │
│   │   └── widgets/
│   │       ├── feature_card.dart
│   │       │   ├── Icon display
│   │       │   ├── Title
│   │       │   └── Description
│   │       │
│   │       ├── stats_card.dart
│   │       │   ├── Icon
│   │       │   ├── Value display
│   │       │   └── Title
│   │       │
│   │       └── theme_selector_card.dart
│   │           ├── Theme icon
│   │           ├── Theme name
│   │           ├── Selection state
│   │           └── Tap handler
│   │
│   └── features/theme/
│       └── providers/
│           └── theme_provider.dart
│               ├── ChangeNotifier
│               ├── Current theme state
│               ├── Load from storage
│               ├── Save to storage
│               ├── setTheme()
│               └── toggleTheme()
│
├── 📦 ASSETS
│   └── assets/
│       ├── Light Theme.svg
│       ├── Dark Theme.svg
│       └── Midnight Theme.svg
│
├── 📚 DOCUMENTATION
│   ├── README.md           # Project overview
│   ├── ARCHITECTURE.md     # Architecture details
│   ├── QUICKSTART.md       # Getting started guide
│   └── lib/BEST_PRACTICES.dart  # Code examples
│
└── ⚙️ CONFIGURATION
    ├── pubspec.yaml        # Dependencies
    ├── analysis_options.yaml  # Linting rules
    └── Platform folders (android/, ios/, web/, etc.)
```

## 🔄 Data Flow Diagram

```
┌─────────────────────────────────────────────────────────┐
│                     USER INTERACTION                     │
└─────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────┐
│                  UI Layer (Screens)                      │
│  • HomeScreen                                            │
│  • ThemeSelectorCard (tap event)                         │
└─────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────┐
│              State Management (Provider)                 │
│  • ThemeProvider.setTheme(newTheme)                     │
│  • Validates theme                                       │
│  • Updates internal state                                │
└─────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────┐
│                Data Layer (Storage)                      │
│  • StorageService.saveString(key, value)                │
│  • SharedPreferences persists data                       │
└─────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────┐
│              Notification to Listeners                   │
│  • notifyListeners() called                             │
│  • All Consumer widgets notified                         │
└─────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────┐
│                   UI Rebuild                             │
│  • MaterialApp gets new ThemeData                        │
│  • Entire app rebuilds with new theme                    │
│  • Visual changes appear instantly                       │
└─────────────────────────────────────────────────────────┘
```

## 🎯 Dependency Graph

```
                    main.dart
                        │
        ┌───────────────┼───────────────┐
        ↓               ↓               ↓
  service_locator  ThemeProvider   app_themes
        │               │               
        ↓               ↓               
  StorageService   storage_service     
        │                               
        ↓                               
 SharedPreferences                      
```

## 🧩 Component Hierarchy

```
MyApp (MaterialApp)
  └── Consumer<ThemeProvider>
      └── HomeScreen
          ├── AppBar
          │   ├── Title
          │   └── Theme toggle button
          │
          ├── Header Section
          │   ├── Welcome text
          │   └── Current theme name
          │
          ├── Theme Preview Card
          │   └── SVG Image
          │
          ├── Theme Selector Section
          │   ├── ThemeSelectorCard (Light)
          │   ├── ThemeSelectorCard (Dark)
          │   └── ThemeSelectorCard (Midnight)
          │
          ├── Statistics Section
          │   ├── StatsCard (Themes)
          │   └── StatsCard (Components)
          │
          ├── Features Section
          │   ├── FeatureCard (Dynamic Theming)
          │   ├── FeatureCard (Persistence)
          │   ├── FeatureCard (Clean Architecture)
          │   └── FeatureCard (Responsive Design)
          │
          └── FloatingActionButton
              └── Theme Info Dialog
```

## 🔌 Dependency Injection Flow

```
App Startup
    ↓
setupServiceLocator()
    ↓
┌─────────────────────────────────────┐
│ Register SharedPreferences          │
│ (Platform-specific storage)         │
└─────────────────────────────────────┘
    ↓
┌─────────────────────────────────────┐
│ Register StorageService              │
│ (Wraps SharedPreferences)           │
└─────────────────────────────────────┘
    ↓
┌─────────────────────────────────────┐
│ Register ThemeProvider               │
│ (Uses StorageService)               │
└─────────────────────────────────────┘
    ↓
Services available via sl<T>()
```

## 📊 State Management Pattern

```
                  ┌──────────────┐
                  │ ThemeProvider│
                  │ (ChangeNotifier)│
                  └──────────────┘
                         │
        ┌────────────────┼────────────────┐
        ↓                ↓                ↓
    _currentTheme   setTheme()     toggleTheme()
        │                │                │
        ↓                ↓                ↓
  AppThemeMode     Save & Notify    Cycle themes
```

## 🎨 Theme Application Flow

```
ThemeProvider.currentTheme
        ↓
_getThemeData(themeMode)
        ↓
┌─────────────────────────┐
│ Switch on themeMode     │
├─────────────────────────┤
│ Light → lightTheme      │
│ Dark → darkTheme        │
│ Midnight → midnightTheme│
└─────────────────────────┘
        ↓
MaterialApp.theme = ThemeData
        ↓
App rebuilds with new colors
```

## 📱 Screen Sections

```
┌────────────────────────────────────┐
│         App Bar                     │
│  "Theme Showcase"  [🌓]            │
├────────────────────────────────────┤
│  Welcome Back!                      │
│  Currently using Light Theme        │
├────────────────────────────────────┤
│  ┌─────────────────────────────┐  │
│  │   Theme Preview (SVG)       │  │
│  └─────────────────────────────┘  │
├────────────────────────────────────┤
│  Select Theme                       │
│  [Light] [Dark] [Midnight]         │
├────────────────────────────────────┤
│  Statistics                         │
│  [Themes: 3] [Components: 12+]     │
├────────────────────────────────────┤
│  Features                           │
│  📱 Dynamic Theming                │
│  💾 Theme Persistence              │
│  🏗️ Clean Architecture             │
│  📱 Responsive Design              │
└────────────────────────────────────┘
                [ℹ️ Theme Info]
```

## 🔑 Key Files & Responsibilities

| File | Responsibility | LOC |
|------|---------------|-----|
| main.dart | App initialization & root widget | ~50 |
| theme_provider.dart | Theme state management | ~60 |
| app_themes.dart | Theme configurations | ~170 |
| home_screen.dart | Main UI screen | ~280 |
| storage_service.dart | Data persistence | ~50 |
| service_locator.dart | DI setup | ~25 |
| app_constants.dart | Constants | ~35 |
| theme_mode_enum.dart | Theme enum | ~30 |

**Total Code**: ~700 lines of production code

---

This map provides a comprehensive visual overview of the entire application structure!
