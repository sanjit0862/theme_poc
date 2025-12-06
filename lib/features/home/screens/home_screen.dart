import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/enums/theme_mode_enum.dart';
import '../../theme/providers/theme_provider.dart';
import '../widgets/feature_card.dart';
import '../widgets/theme_selector_card.dart';
import '../widgets/stats_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final currentTheme = themeProvider.currentTheme;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Theme Showcase'),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: () => themeProvider.toggleTheme(),
            tooltip: 'Toggle Theme',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.spacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              _buildHeader(context, currentTheme),
              const SizedBox(height: AppConstants.spacingL),
              
              // Theme Preview
              _buildThemePreview(context, currentTheme),
              const SizedBox(height: AppConstants.spacingL),
              
              // Theme Selector
              _buildThemeSelector(context, themeProvider),
              const SizedBox(height: AppConstants.spacingL),
              
              // Stats Section
              _buildStatsSection(context),
              const SizedBox(height: AppConstants.spacingL),
              
              // Features Section
              _buildFeaturesSection(context),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showThemeInfo(context, currentTheme);
        },
        icon: const Icon(Icons.info_outline),
        label: const Text('Theme Info'),
      ),
    );
  }
  
  Widget _buildHeader(BuildContext context, AppThemeMode currentTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome Back!',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: AppConstants.spacingS),
        Text(
          'Currently using ${currentTheme.displayName}',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
      ],
    );
  }
  
  Widget _buildThemePreview(BuildContext context, AppThemeMode currentTheme) {
    return Card(
      elevation: 4,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppConstants.spacingL),
        child: Column(
          children: [
            Text(
              'Current Theme Preview',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppConstants.spacingM),
            SvgPicture.asset(
              currentTheme.assetPath,
              height: 150,
              placeholderBuilder: (context) => const CircularProgressIndicator(),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildThemeSelector(BuildContext context, ThemeProvider themeProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Theme',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: AppConstants.spacingM),
        Row(
          children: AppThemeMode.values.map((theme) {
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: ThemeSelectorCard(
                  theme: theme,
                  isSelected: themeProvider.currentTheme == theme,
                  onTap: () => themeProvider.setTheme(theme),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
  
  Widget _buildStatsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Statistics',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: AppConstants.spacingM),
        Row(
          children: [
            Expanded(
              child: StatsCard(
                title: 'Themes',
                value: '3',
                icon: Icons.palette,
              ),
            ),
            SizedBox(width: AppConstants.spacingM),
            Expanded(
              child: StatsCard(
                title: 'Components',
                value: '12+',
                icon: Icons.widgets,
              ),
            ),
          ],
        ),
      ],
    );
  }
  
  Widget _buildFeaturesSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Features',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: AppConstants.spacingM),
        const FeatureCard(
          icon: Icons.color_lens,
          title: 'Dynamic Theming',
          description: 'Switch between multiple beautiful themes instantly',
        ),
        const SizedBox(height: AppConstants.spacingM),
        const FeatureCard(
          icon: Icons.save,
          title: 'Theme Persistence',
          description: 'Your theme preference is saved automatically',
        ),
        const SizedBox(height: AppConstants.spacingM),
        const FeatureCard(
          icon: Icons.architecture,
          title: 'Clean Architecture',
          description: 'Built with scalable and maintainable code structure',
        ),
        const SizedBox(height: AppConstants.spacingM),
        const FeatureCard(
          icon: Icons.devices,
          title: 'Responsive Design',
          description: 'Looks great on all screen sizes and platforms',
        ),
      ],
    );
  }
  
  void _showThemeInfo(BuildContext context, AppThemeMode currentTheme) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(currentTheme.displayName),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Theme Details',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppConstants.spacingM),
            _buildInfoRow(
              context,
              'Primary Color',
              _getColorHex(Theme.of(context).colorScheme.primary),
            ),
            _buildInfoRow(
              context,
              'Secondary Color',
              _getColorHex(Theme.of(context).colorScheme.secondary),
            ),
            _buildInfoRow(
              context,
              'Surface Color',
              _getColorHex(Theme.of(context).colorScheme.surface),
            ),
            _buildInfoRow(
              context,
              'Background Color',
              _getColorHex(Theme.of(context).scaffoldBackgroundColor),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
  
  Widget _buildInfoRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
  
  String _getColorHex(Color color) {
    return '#${color.value.toRadixString(16).substring(2).toUpperCase()}';
  }
}
