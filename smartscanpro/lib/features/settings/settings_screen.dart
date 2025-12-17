/// Écran des paramètres de l'application
library;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/utils/constants.dart';
import '../../shared/widgets/custom_app_bar.dart';
import 'settings_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final controller = Provider.of<SettingsController>(context);

    return Scaffold(
      appBar: CustomAppBar(
        title: l10n.settings,
        showBackButton: false, // Accessible via la bottom bar
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSizes.paddingMedium),
        children: [
          // Section Apparence
          _buildSectionHeader(context, l10n.theme),
          Card(
            child: Column(
              children: [
                RadioListTile<ThemeMode>(
                  title: Text(l10n.lightMode),
                  value: ThemeMode.light,
                  groupValue: controller.themeMode,
                  activeColor: AppColors.primaryColor,
                  secondary: const Icon(Icons.wb_sunny_outlined),
                  onChanged: controller.updateThemeMode,
                ),
                const Divider(height: 1),
                RadioListTile<ThemeMode>(
                  title: Text(l10n.darkMode),
                  value: ThemeMode.dark,
                  groupValue: controller.themeMode,
                  activeColor: AppColors.primaryColor,
                  secondary: const Icon(Icons.nightlight_round),
                  onChanged: controller.updateThemeMode,
                ),
                const Divider(height: 1),
                RadioListTile<ThemeMode>(
                  title: Text("Système"), // À ajouter aux traductions si nécessaire
                  value: ThemeMode.system,
                  groupValue: controller.themeMode,
                  activeColor: AppColors.primaryColor,
                  secondary: const Icon(Icons.brightness_auto),
                  onChanged: controller.updateThemeMode,
                ),
              ],
            ),
          ),
          
          const SizedBox(height: AppSizes.paddingLarge),

          // Section Langue
          _buildSectionHeader(context, l10n.language),
          Card(
            child: Column(
              children: [
                RadioListTile<String>(
                  title: Text(l10n.french),
                  value: 'fr',
                  groupValue: controller.locale.languageCode,
                  activeColor: AppColors.primaryColor,
                  secondary: const Text("🇫🇷", style: TextStyle(fontSize: 24)),
                  onChanged: (val) {
                    if (val != null) controller.updateLocale(Locale(val));
                  },
                ),
                const Divider(height: 1),
                RadioListTile<String>(
                  title: Text(l10n.english),
                  value: 'en',
                  groupValue: controller.locale.languageCode,
                  activeColor: AppColors.primaryColor,
                  secondary: const Text("🇺🇸", style: TextStyle(fontSize: 24)),
                  onChanged: (val) {
                    if (val != null) controller.updateLocale(Locale(val));
                  },
                ),
                const Divider(height: 1),
                RadioListTile<String>(
                  title: Text(l10n.arabic),
                  value: 'ar',
                  groupValue: controller.locale.languageCode,
                  activeColor: AppColors.primaryColor,
                  secondary: const Text("🇸🇦", style: TextStyle(fontSize: 24)),
                  onChanged: (val) {
                    if (val != null) controller.updateLocale(Locale(val));
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSizes.paddingLarge),

          // Section Notifications & Sons
          _buildSectionHeader(context, l10n.notifications),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: Text(l10n.enableSound),
                  secondary: const Icon(Icons.volume_up),
                  value: controller.soundEnabled,
                  activeColor: AppColors.primaryColor,
                  onChanged: controller.toggleSound,
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: Text(l10n.enableVibration),
                  secondary: const Icon(Icons.vibration),
                  value: controller.vibrationEnabled,
                  activeColor: AppColors.primaryColor,
                  onChanged: controller.toggleVibration,
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: Text(l10n.enableNotifications),
                  secondary: const Icon(Icons.notifications_active),
                  value: controller.notificationsEnabled,
                  activeColor: AppColors.primaryColor,
                  onChanged: controller.toggleNotifications,
                ),
              ],
            ),
          ),
          
          const SizedBox(height: AppSizes.paddingLarge),
          
          // Section Informations
          _buildSectionHeader(context, l10n.about),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: Text(l10n.version),
                  trailing: const Text("1.0.0"),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: Text(l10n.developer),
                  trailing: const Text("SmartScan Team"),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSizes.paddingSmall, 
        bottom: AppSizes.paddingSmall,
      ),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: AppColors.primaryColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
